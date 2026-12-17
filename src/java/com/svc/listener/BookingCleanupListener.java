package com.svc.listener;

import com.svc.dao.AdminShowtimeDAO;
import com.svc.dao.BookingDAO;
import com.svc.dao.ComboOrderDAO;
import com.svc.dao.SeatLockDAO;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import java.util.concurrent.Executors;
import java.util.concurrent.ScheduledExecutorService;
import java.util.concurrent.TimeUnit;

@WebListener
public class BookingCleanupListener implements ServletContextListener {

    private ScheduledExecutorService scheduler;

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        scheduler = Executors.newSingleThreadScheduledExecutor(r -> {
            Thread t = new Thread(r, "svc-booking-cleanup");
            t.setDaemon(true);
            return t;
        });
        BookingDAO bookingDAO = new BookingDAO();
        ComboOrderDAO comboOrderDAO = new ComboOrderDAO();
        SeatLockDAO seatLockDAO = new SeatLockDAO();
        AdminShowtimeDAO adminShowtimeDAO = new AdminShowtimeDAO();
        scheduler.scheduleAtFixedRate(() -> {
            try {
                bookingDAO.expireStalePendingBookings();
                comboOrderDAO.expireStalePendingOrders();
                seatLockDAO.deleteExpiredLocks();
                adminShowtimeDAO.cleanupExpired();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }, 60, 60, TimeUnit.SECONDS);
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        if (scheduler != null) {
            scheduler.shutdownNow();
        }
    }
}
