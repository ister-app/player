#include "my_application.h"

#include <flutter_linux/flutter_linux.h>
#ifdef GDK_WINDOWING_X11
#include <gdk/gdkx.h>
#endif

#include "flutter/generated_plugin_registrant.h"

struct _MyApplication {
  GtkApplication parent_instance;
  char** dart_entrypoint_arguments;
};

G_DEFINE_TYPE(MyApplication, my_application, GTK_TYPE_APPLICATION)

// A SteamOS game-mode session (Steam Deck or Steam Machine under gamescope)
// has no window manager chrome: the window must be undecorated and
// fullscreen or gamescope scales it oddly. ISTER_TV_MODE=1 forces the same
// for testing; the Dart side (PlatformService.isGamescopeSession) reads the
// same variables.
static gboolean is_gamescope_session() {
  return g_strcmp0(g_getenv("XDG_CURRENT_DESKTOP"), "gamescope") == 0 ||
         g_strcmp0(g_getenv("SteamOS"), "1") == 0 ||
         g_strcmp0(g_getenv("SteamDeck"), "1") == 0 ||
         g_strcmp0(g_getenv("ISTER_TV_MODE"), "1") == 0;
}

// Started by the login autostart entry (`--background`, see
// lib/utils/background/BackgroundPreferences.dart): the app lives behind its
// tray icon and the window stays hidden until Dart asks for it.
static gboolean wants_background_start(MyApplication* self) {
  return self->dart_entrypoint_arguments != nullptr &&
         g_strv_contains(
             static_cast<const gchar* const*>(self->dart_entrypoint_arguments),
             "--background");
}

// Called when the first Flutter frame is rendered.
static void first_frame_cb(MyApplication* self, FlView* view) {
  gtk_widget_show(gtk_widget_get_toplevel(GTK_WIDGET(view)));
}

// Implements GApplication::activate.
static void my_application_activate(GApplication* application) {
  MyApplication* self = MY_APPLICATION(application);
  GtkWindow* window =
      GTK_WINDOW(gtk_application_window_new(GTK_APPLICATION(application)));

  gboolean gamescope = is_gamescope_session();

  // Use a header bar when running in GNOME as this is the common style used
  // by applications and is the setup most users will be using (e.g. Ubuntu
  // desktop).
  // If running on X and not using GNOME then just use a traditional title bar
  // in case the window manager does more exotic layout, e.g. tiling.
  // If running on Wayland assume the header bar will work (may need changing
  // if future cases occur).
  gboolean use_header_bar = !gamescope;
#ifdef GDK_WINDOWING_X11
  GdkScreen* screen = gtk_window_get_screen(window);
  if (GDK_IS_X11_SCREEN(screen)) {
    const gchar* wm_name = gdk_x11_screen_get_window_manager_name(screen);
    if (g_strcmp0(wm_name, "GNOME Shell") != 0) {
      use_header_bar = FALSE;
    }
  }
#endif
  if (use_header_bar) {
    GtkHeaderBar* header_bar = GTK_HEADER_BAR(gtk_header_bar_new());
    gtk_widget_show(GTK_WIDGET(header_bar));
    gtk_header_bar_set_title(header_bar, "Ister player");
    gtk_header_bar_set_show_close_button(header_bar, TRUE);
    gtk_window_set_titlebar(window, GTK_WIDGET(header_bar));
  } else {
    gtk_window_set_title(window, "Ister player");
  }

  // The default size only matters outside gamescope (and as the size the
  // window falls back to if fullscreen ever ends); under gamescope the
  // fullscreen request below adopts whatever resolution the compositor
  // provides (Deck panel, Steam Machine TV, external display).
  gtk_window_set_default_size(window, 1280, 720);
  if (gamescope) {
    gtk_window_set_decorated(window, FALSE);
    gtk_window_fullscreen(window);
  }

  g_autoptr(FlDartProject) project = fl_dart_project_new();
  fl_dart_project_set_dart_entrypoint_arguments(project, self->dart_entrypoint_arguments);

  FlView* view = fl_view_new(project);
  gtk_widget_show(GTK_WIDGET(view));
  gtk_container_add(GTK_CONTAINER(window), GTK_WIDGET(view));

  // The window appears with the first frame, not before: a second launch
  // that only wakes the running instance (the single-instance lock in
  // main.dart) exits before it draws anything, and so never flashes an empty
  // window. A background start skips even that — Dart shows the window later,
  // or right away when background mode turns out to be off. Either way the
  // view has to be realized, or the engine never starts rendering.
  //
  // Not under gamescope: it has no second launches and no background mode,
  // and a fullscreen window mapped *after* its first frame stayed black
  // there until the resolution changed — nothing asks an idle Flutter view
  // for another frame, and gamescope does not resize a window it maps.
  if (gamescope) {
    gtk_widget_show(GTK_WIDGET(window));
  } else if (!wants_background_start(self)) {
    g_signal_connect_swapped(view, "first-frame", G_CALLBACK(first_frame_cb),
                             self);
  }
  gtk_widget_realize(GTK_WIDGET(view));

  fl_register_plugins(FL_PLUGIN_REGISTRY(view));

  gtk_widget_grab_focus(GTK_WIDGET(view));
}

// Implements GApplication::local_command_line.
static gboolean my_application_local_command_line(GApplication* application, gchar*** arguments, int* exit_status) {
  MyApplication* self = MY_APPLICATION(application);
  // Strip out the first argument as it is the binary name.
  self->dart_entrypoint_arguments = g_strdupv(*arguments + 1);

  g_autoptr(GError) error = nullptr;
  if (!g_application_register(application, nullptr, &error)) {
     g_warning("Failed to register: %s", error->message);
     *exit_status = 1;
     return TRUE;
  }

  g_application_activate(application);
  *exit_status = 0;

  return TRUE;
}

// Implements GApplication::startup.
static void my_application_startup(GApplication* application) {
  //MyApplication* self = MY_APPLICATION(object);

  // Perform any actions required at application startup.

  G_APPLICATION_CLASS(my_application_parent_class)->startup(application);
}

// Implements GApplication::shutdown.
static void my_application_shutdown(GApplication* application) {
  //MyApplication* self = MY_APPLICATION(object);

  // Perform any actions required at application shutdown.

  G_APPLICATION_CLASS(my_application_parent_class)->shutdown(application);
}

// Implements GObject::dispose.
static void my_application_dispose(GObject* object) {
  MyApplication* self = MY_APPLICATION(object);
  g_clear_pointer(&self->dart_entrypoint_arguments, g_strfreev);
  G_OBJECT_CLASS(my_application_parent_class)->dispose(object);
}

static void my_application_class_init(MyApplicationClass* klass) {
  G_APPLICATION_CLASS(klass)->activate = my_application_activate;
  G_APPLICATION_CLASS(klass)->local_command_line = my_application_local_command_line;
  G_APPLICATION_CLASS(klass)->startup = my_application_startup;
  G_APPLICATION_CLASS(klass)->shutdown = my_application_shutdown;
  G_OBJECT_CLASS(klass)->dispose = my_application_dispose;
}

static void my_application_init(MyApplication* self) {}

MyApplication* my_application_new() {
  return MY_APPLICATION(g_object_new(my_application_get_type(),
                                     "application-id", APPLICATION_ID,
                                     "flags", G_APPLICATION_NON_UNIQUE,
                                     nullptr));
}
