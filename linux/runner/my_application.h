#ifndef RUNNER_MY_APPLICATION_H_
#define RUNNER_MY_APPLICATION_H_

#include <gtk/gtk.h>

struct _MyApplication {
  GtkApplication parent_instance;
};

typedef struct _MyApplication MyApplication;

GType my_application_get_type();
MyApplication* my_application_new();

#endif
