import 'package:rxdart/rxdart.dart';

import 'custom_auth_manager.dart';

class ProjectRafhiAuthUser {
  ProjectRafhiAuthUser({required this.loggedIn, this.uid});

  bool loggedIn;
  String? uid;
}

/// Generates a stream of the authenticated user.
BehaviorSubject<ProjectRafhiAuthUser> projectRafhiAuthUserSubject =
    BehaviorSubject.seeded(ProjectRafhiAuthUser(loggedIn: false));
Stream<ProjectRafhiAuthUser> projectRafhiAuthUserStream() =>
    projectRafhiAuthUserSubject
        .asBroadcastStream()
        .map((user) => currentUser = user);
