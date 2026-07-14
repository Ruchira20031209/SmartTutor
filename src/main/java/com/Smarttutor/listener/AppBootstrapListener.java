package com.Smarttutor.listener;

import com.Smarttutor.util.StorageUtil;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;

public class AppBootstrapListener implements ServletContextListener {
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        StorageUtil.configure(sce.getServletContext());
    }
}
