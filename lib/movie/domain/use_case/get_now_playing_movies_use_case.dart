import 'package:dartz/dartz.dart';
import 'package:your_movies_clean_architecture/core/usecase/base_use_case.dart';
import 'package:your_movies_clean_architecture/movie/domain/entity/movie_entity.dart';

import '../../../core/error/failure.dart';
import '../domain_repo/base_movie_repo.dart';

class GetNowPlayingMoviesUseCase extends BaseUseCase<List<MovieEntity>,NoParameter> {
  final BaseMovieRepo baseMovieRpo;

  GetNowPlayingMoviesUseCase(this.baseMovieRpo);

  @override
  Future<Either<Failure, List<MovieEntity>>> call(NoParameter noParameter) async {
    return await baseMovieRpo.getNowPlayingMovies();
  }
}
