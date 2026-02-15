import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../serviceLocator.dart';
import '../bloc/ExpiryBloc/ExpiryBloc.dart';
import '../bloc/detailsBloc/detailBloc.dart';
import '../bloc/detailsBloc/events.dart';
import '../widgets/LinkDetView.dart';





class LinksDetailsScreen extends StatefulWidget {
  final String id ;
  const LinksDetailsScreen({
    super.key,
    required this.id
  });

  @override
  State<LinksDetailsScreen> createState() => _LinksDetailsScreenState();
}

class _LinksDetailsScreenState extends State<LinksDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider<DetailsBloc>(
            create: (_) => getIt<DetailsBloc>()..add(GetMediaDetails(id: widget.id)),
          ),
          BlocProvider<ExpireBloc>(
            create: (_) => getIt<ExpireBloc>(),
          ),
        ],
        child: LinkView(id : widget.id)
    );
  }
}
