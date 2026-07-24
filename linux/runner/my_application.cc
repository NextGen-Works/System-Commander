#include "my_application.h"

#include <flutter_linux/flutter_linux.h>
#include <flutter/generated_plugin_registrant.h>
#include <linux/limits.h>
#include <sys/stat.h>
#include <cstdlib>
#include <cstring>

G_DEFINE_TYPE(MyApplication, my_application, GTK_TYPE_APPLICATION)

static FlView* create_flutter_view(GtkApplication* app) {
  g_autoptr(FlDartProject) project = fl_dart_project_new();
  GtkWindow* window = GTK_WINDOW(gtk_application_window_new(app));

  gtk_window_set_default_size(window, 1280, 720);
  gtk_window_set_title(window, "System Commander");

  FlView* view = fl_view_new(project);
  gtk_container_add(GTK_CONTAINER(window), GTK_WIDGET(view));
  gtk_widget_show_all(GTK_WIDGET(window));

  fl_register_plugins(FL_PLUGIN_REGISTRY(view));
  return view;
}

static void my_application_activate(GApplication* application) {
  create_flutter_view(GTK_APPLICATION(application));
}

static void my_application_class_init(MyApplicationClass* klass) {
  G_APPLICATION_CLASS(klass)->activate = my_application_activate;
}

static void my_application_init(MyApplication* self) {}

MyApplication* my_application_new() {
  return MY_APPLICATION(g_object_new(
      my_application_get_type(),
      "application-id", "com.systemcommander.app",
      "flags", G_APPLICATION_NON_UNIQUE,
      nullptr));
}
