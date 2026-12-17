package com.svc.util;

public final class SqlOrderUtil {

    private SqlOrderUtil() {
    }

    public static String naturalOrderExpr(String col, String dir) {
        String prefix = "CASE WHEN PATINDEX('%[0-9]%', " + col + ") > 0 "
                + "THEN LEFT(" + col + ", PATINDEX('%[0-9]%', " + col + ") - 1) ELSE " + col + " END";
        String num = "CASE WHEN PATINDEX('%[0-9]%', " + col + ") > 0 "
                + "THEN TRY_CAST(SUBSTRING(" + col + ", PATINDEX('%[0-9]%', " + col + "), "
                + "CASE WHEN PATINDEX('%[^0-9]%', SUBSTRING(" + col + ", PATINDEX('%[0-9]%', " + col + "), 100)) > 0 "
                + "THEN PATINDEX('%[^0-9]%', SUBSTRING(" + col + ", PATINDEX('%[0-9]%', " + col + "), 100)) - 1 ELSE 100 END) AS BIGINT) "
                + "ELSE 0 END";
        return prefix + " " + dir + ", " + num + " " + dir + ", " + col + " " + dir;
    }
}
