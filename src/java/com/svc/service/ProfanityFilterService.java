package com.svc.service;

import com.svc.dao.BannedWordDAO;
import com.svc.model.BannedWord;
import java.text.Normalizer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class ProfanityFilterService {

    public static class ValidationResult {
        private final boolean clean;
        private final String matchedTerm;
        private final String category;

        public ValidationResult(boolean clean, String matchedTerm, String category) {
            this.clean = clean;
            this.matchedTerm = matchedTerm;
            this.category = category;
        }

        public boolean isClean() {
            return clean;
        }

        public String getMatchedTerm() {
            return matchedTerm;
        }

        public String getCategory() {
            return category;
        }
    }

    private static class CompiledRule {
        final String rawPattern;
        final String category;
        final String matchType;
        final Pattern symbolRegex;
        final Pattern boundaryRegex;
        final Pattern collapsedBoundaryRegex;

        CompiledRule(String rawPattern, String category, String matchType,
                     Pattern symbolRegex, Pattern boundaryRegex, Pattern collapsedBoundaryRegex) {
            this.rawPattern = rawPattern;
            this.category = category;
            this.matchType = matchType;
            this.symbolRegex = symbolRegex;
            this.boundaryRegex = boundaryRegex;
            this.collapsedBoundaryRegex = collapsedBoundaryRegex;
        }
    }

    private static final ProfanityFilterService INSTANCE = new ProfanityFilterService();
    private static final Pattern DIACRITICS = Pattern.compile("\\p{M}+");
    private static final Pattern SINGLE_LETTER_RUN = Pattern.compile("(?<![a-z0-9])([a-z0-9](?:[\\s._\\-*]+(?=[a-z0-9](?![a-z0-9]))[a-z0-9]){1,})(?![a-z0-9])");

    private final BannedWordDAO bannedWordDAO = new BannedWordDAO();
    private volatile List<CompiledRule> cachedRules = null;

    private ProfanityFilterService() {
    }

    public static ProfanityFilterService getInstance() {
        return INSTANCE;
    }

    public void invalidateCache() {
        cachedRules = null;
    }

    private List<CompiledRule> getRules() {
        List<CompiledRule> rules = cachedRules;
        if (rules == null) {
            synchronized (this) {
                rules = cachedRules;
                if (rules == null) {
                    rules = loadAndCompileRules();
                    cachedRules = rules;
                }
            }
        }
        return rules;
    }

    private List<CompiledRule> loadAndCompileRules() {
        List<BannedWord> words = bannedWordDAO.getActiveBannedWords();
        List<CompiledRule> compiled = new ArrayList<>();
        for (BannedWord bw : words) {
            String pat = bw.getPattern();
            if (pat == null || pat.isBlank()) {
                continue;
            }
            String type = bw.getMatchType();
            if ("SYMBOL_REGEX".equalsIgnoreCase(type)) {
                try {
                    Pattern p = Pattern.compile(pat, Pattern.CASE_INSENSITIVE | Pattern.UNICODE_CASE);
                    compiled.add(new CompiledRule(pat, bw.getCategory(), type, p, null, null));
                } catch (Exception ignored) {
                }
            } else {
                String normPat = normalizeText(pat);
                if (normPat.isEmpty()) {
                    continue;
                }
                Pattern boundary = Pattern.compile("(?<![a-z0-9])" + Pattern.quote(normPat) + "(?![a-z0-9])");
                String collapsedPat = collapseRepeats(normPat);
                Pattern collapsedBoundary = Pattern.compile("(?<![a-z0-9])" + Pattern.quote(collapsedPat) + "(?![a-z0-9])");
                compiled.add(new CompiledRule(pat, bw.getCategory(), type, null, boundary, collapsedBoundary));
            }
        }
        return Collections.unmodifiableList(compiled);
    }

    public ValidationResult validate(String input) {
        if (input == null || input.isBlank()) {
            return new ValidationResult(true, null, null);
        }

        List<CompiledRule> rules = getRules();

        // Layer 1: Raw obscene symbol / obfuscated regex check
        for (CompiledRule rule : rules) {
            if (rule.symbolRegex != null && rule.symbolRegex.matcher(input).find()) {
                return new ValidationResult(false, rule.rawPattern, rule.category);
            }
        }

        // Layer 2: Vietnamese accent stripping + leetspeak normalization
        String normalized = normalizeText(input);

        // Layer 3: Repeat collapse + single-letter spacing collapse (e.g. "c a c", "looooon")
        String repeatCollapsed = collapseRepeats(normalized);
        String spaceCollapsed = collapseSingleLetterSpacing(normalized);
        String spaceAndRepeatCollapsed = collapseRepeats(spaceCollapsed);

        // Layer 4: Word / phrase boundary matching
        for (CompiledRule rule : rules) {
            if (rule.boundaryRegex == null) {
                continue;
            }
            if (rule.boundaryRegex.matcher(normalized).find()
                    || rule.boundaryRegex.matcher(spaceCollapsed).find()
                    || rule.collapsedBoundaryRegex.matcher(repeatCollapsed).find()
                    || rule.collapsedBoundaryRegex.matcher(spaceAndRepeatCollapsed).find()) {
                return new ValidationResult(false, rule.rawPattern, rule.category);
            }
        }

        return new ValidationResult(true, null, null);
    }

    private static String normalizeText(String raw) {
        String replaced = raw.replace('\u0111', 'd').replace('\u0110', 'd');
        String nfd = Normalizer.normalize(replaced, Normalizer.Form.NFD);
        String noAccents = DIACRITICS.matcher(nfd).replaceAll("").toLowerCase(Locale.ROOT);
        StringBuilder sb = new StringBuilder(noAccents.length());
        for (int i = 0; i < noAccents.length(); i++) {
            char c = noAccents.charAt(i);
            switch (c) {
                case '0' -> sb.append('o');
                case '1', '!' -> sb.append('i');
                case '3' -> sb.append('e');
                case '4', '@' -> sb.append('a');
                case '5', '$' -> sb.append('s');
                case '7' -> sb.append('t');
                default -> sb.append(c);
            }
        }
        return sb.toString().replaceAll("\\s+", " ").trim();
    }

    private static String collapseRepeats(String text) {
        if (text.isEmpty()) {
            return text;
        }
        StringBuilder sb = new StringBuilder(text.length());
        char prev = 0;
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (c >= 'a' && c <= 'z' && c == prev) {
                continue;
            }
            sb.append(c);
            prev = c;
        }
        return sb.toString();
    }

    private static String collapseSingleLetterSpacing(String text) {
        Matcher m = SINGLE_LETTER_RUN.matcher(text);
        StringBuffer sb = new StringBuffer();
        while (m.find()) {
            String joined = m.group(1).replaceAll("[\\s._\\-*]+", "");
            m.appendReplacement(sb, Matcher.quoteReplacement(joined));
        }
        m.appendTail(sb);
        return sb.toString();
    }
}
