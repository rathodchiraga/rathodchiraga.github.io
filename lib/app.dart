import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'data.dart';
import 'pages.dart';
import 'widgets.dart';

class App extends StatelessComponent {
  const App(this.data, {super.key});

  final SiteData data;

  @override
  Component build(BuildContext context) {
    Route page(String path, String title, Component Function(SiteData) body) => Route(
      path: path,
      title: '$title | ${data.profile['name']}',
      builder: (context, state) => shell(data, path, body(data)),
    );

    return Router(
      routes: [
        page('/', 'Home', homePage),
        page('/about', 'About', aboutPage),
        page('/projects', 'Projects', projectsPage),
        page('/experience', 'Experience', experiencePage),
        page('/contact', 'Contact', contactPage),
      ],
    );
  }
}
