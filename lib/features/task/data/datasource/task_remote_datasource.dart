import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../../../core/config/api_driver.dart';
import '../../../../core/config/handle_response.dart';
import '../models/request/create_reminder_reaquest_model.dart';
import '../models/request/create_task_request_model.dart';
import '../models/response/comment_task_response_model.dart';
import '../models/response/create_reminder_response_model.dart';
import '../models/response/create_task_response_model.dart';
import '../models/response/detail_task_response_model.dart';
import '../models/response/task_response_model.dart';

class TaskRemoteDatasource {
  final _driver = ApiDriver();

  Future<Either<String, TaskResponseModel>> getTasks() async {
    try {
      final response = await _driver.request(
        method: ApiMethod.get,
        url: '/tasks',
      );

      return handleResponse(
        response: response,
        fromJson: (String body) => TaskResponseModel.fromJson(body),
        errorMessage: 'Gagal memuat data tugas, silakan coba lagi',
      );
    } catch (e) {
      return const Left('Gagal memuat data tugas, silakan coba lagi');
    }
  }

  Future<Either<String, CreateTaskResponseModel>> createTask(
    CreateTaskRequestModel request,
  ) async {
    try {
      final files = <http.MultipartFile>[];
      if (request.fileTask != null) {
        files.add(
          await http.MultipartFile.fromPath(
            'file_task',
            request.fileTask!.path,
          ),
        );
      }

      final response = await _driver.request(
        method: ApiMethod.post,
        url: '/tasks',
        fields: request.toMap(),
        files: files,
        isMultipart: true,
      );

      return handleResponse(
        response: response,
        fromJson: (String body) => CreateTaskResponseModel.fromJson(body),
        errorMessage: 'Gagal mengirim tugas, silakan coba lagi',
      );
    } catch (e) {
      return const Left('Gagal mengirim tugas, silakan coba lagi');
    }
  }

  Future<Either<String, DetailTaskResponseModel>> getDetailTask(int id) async {
    try {
      final response = await _driver.request(
        method: ApiMethod.get,
        url: '/tasks/$id',
      );

      return handleResponse(
        response: response,
        fromJson: (String body) => DetailTaskResponseModel.fromJson(body),
        errorMessage: 'Gagal memuat detail tugas, silakan coba lagi',
      );
    } catch (e) {
      return const Left('Gagal memuat detail tugas, silakan coba lagi');
    }
  }

  Future<Either<String, CommentTaskResponseModel>> commentTask({
    required int taskId,
    required String comment,
  }) async {
    try {
      final response = await _driver.request(
        method: ApiMethod.post,
        url: '/tasks/$taskId/comments',
        body: '{"comment": "$comment"}',
      );

      return handleResponse(
        response: response,
        fromJson: (String body) => CommentTaskResponseModel.fromJson(body),
        errorMessage: 'Gagal mengirim komentar, silakan coba lagi',
      );
    } catch (e) {
      return const Left('Gagal mengirim komentar, silakan coba lagi');
    }
  }

  Future<Either<String, CreateTaskResponseModel>> updateTask({
    required int id,
    required CreateTaskRequestModel request,
  }) async {
    try {
      final files = <http.MultipartFile>[];
      if (request.fileTask != null) {
        files.add(
          await http.MultipartFile.fromPath(
            'file_task',
            request.fileTask!.path,
          ),
        );
      }

      final response = await _driver.request(
        method: ApiMethod.put,
        url: '/tasks/$id',
        fields: request.toMap(),
        files: files,
        isMultipart: true,
      );

      return handleResponse(
        response: response,
        fromJson: (String body) => CreateTaskResponseModel.fromJson(body),
        errorMessage: 'Gagal memperbarui tugas, silakan coba lagi',
      );
    } catch (e) {
      return const Left('Gagal memperbarui tugas, silakan coba lagi');
    }
  }

  Future<Either<String, String>> deleteTask(int id) async {
    try {
      final response = await _driver.request(
        method: ApiMethod.delete,
        url: '/tasks/$id',
      );

      return handleResponse<String>(
        response: response,
        fromJson: (String body) => 'Tugas berhasil dihapus',
        errorMessage: 'Gagal menghapus tugas, silakan coba lagi',
      );
    } catch (e) {
      return const Left('Gagal menghapus tugas, silakan coba lagi');
    }
  }

  Future<Either<String, CreateReminderResponseModel>> createReminder(
    CreateReminderRequestModel request,
  ) async {
    try {
      final response = await _driver.request(
        method: ApiMethod.post,
        url: '/reminders',
        body: request.toJson(),
      );

      return handleResponse(
        response: response,
        fromJson: (String body) => CreateReminderResponseModel.fromJson(body),
        errorMessage: 'Gagal membuat pengingat, silakan coba lagi',
      );
    } catch (e) {
      return const Left('Gagal membuat pengingat, silakan coba lagi');
    }
  }
}
