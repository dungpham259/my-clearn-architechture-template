import 'package:dartz/dartz.dart';
import 'package:voice_memory/app_core/exception/app_exception.dart';
import 'package:voice_memory/domain/entities/tag.dart';

abstract class TagRepository {
  Future<Either<AppException, List<Tag>>> getAllTags();
  
  Future<Either<AppException, Tag>> createTag(String name, {String? description, int? color});
  
  Future<Either<AppException, Unit>> deleteTag(String id);
  
  Future<Either<AppException, Tag>> updateTag(Tag tag);
  
  Future<Either<AppException, List<Tag>>> searchTags(String query);
  
  Future<Either<AppException, List<Tag>>> getMostUsedTags({int limit = 10});
}