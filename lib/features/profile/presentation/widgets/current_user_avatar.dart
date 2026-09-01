import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/core/common/widgets/skeleton_circle.dart';

import 'package:mero_din_app/features/profile/presentation/bloc/current_user_bloc.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/features/profile/presentation/bloc/current_user_state.dart';

class CurrentUserAvatar extends StatelessWidget {
  final double radius;

  const CurrentUserAvatar({super.key, this.radius = 20});

  @override
  Widget build(BuildContext context) {
    final size = radius * 2;

    return InkWell(
      onTap: () {
        context.router.push(UserProfileRoute());
      },
      child: BlocBuilder<CurrentUserBloc, CurrentUserState>(
        builder: (context, state) {
          Widget avatar;

          if (state is CurrentUserLoading) {
            avatar = SkeletonCircle(radius: radius);
          } else if (state is CurrentUserLoaded) {
            final user = state.userEntity;
            avatar = ClipOval(
              child: CachedNetworkImage(
                imageUrl: "${ApiConstants.baseUrl}${user.imgUrl}",
                width: size,
                height: size,
                fit: BoxFit.cover,
                placeholder: (context, url) => SizedBox(
                  width: size,
                  height: size,
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
                errorWidget: (context, url, error) => CircleAvatar(
                  radius: radius,
                  backgroundColor: Colors.blue,
                  child: const Icon(
                    Icons.person,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
            );
          } else {
            avatar = CircleAvatar(
              radius: radius,
              backgroundColor: Colors.blue,
              child: const Icon(Icons.person, color: Colors.white, size: 16),
            );
          }

          return SizedBox(
            width: size,
            height: size,
            child: Center(
              child: Container(
                width: size,
                height: size,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.blue, width: 2),
                ),
                child: avatar,
              ),
            ),
          );
        },
      ),
    );
  }
}
