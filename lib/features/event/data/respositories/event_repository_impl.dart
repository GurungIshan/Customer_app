import 'package:mero_din_app/core/errors/no_internet_exception.dart';
import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/core/network/network_info.dart';
import 'package:mero_din_app/features/event/data/datasources/event_remote_datasource.dart';
import 'package:mero_din_app/features/event/data/models/event_model.dart';
import 'package:mero_din_app/features/event/domain/entities/event_entity.dart';
import 'package:mero_din_app/features/event/domain/repositories/event_repository.dart';

import '../../domain/entities/get_event_entity.dart';

class EventRepositoryImpl implements EventRepository {
  final EventRemoteDatasource remoteDataSource;
  final NetworkInfo networkInfo;

  EventRepositoryImpl(this.remoteDataSource, this.networkInfo);

  @override
  Future<List<EventGroupEntity>> getEvents(
    String fromDate,
    String toDate,
    int teamInfoID,
  ) async {
    final result = await remoteDataSource.getEvent(
      fromDate,
      toDate,
      teamInfoID,
    );

    return result;
  }

  @override
  Future<void> addEvent(EventEntity event) async {
    final model = EventModel(
      id: event.id,
      title: event.title,

      priority: event.priority,

      photoLoc: event.photoLoc,
      pdfLoc: event.pdfLoc,
      voiceDoc: event.voiceDoc,
      workStatusID: event.workStatusID,
      eventDate: event.eventDate,
      eventTime: event.eventTime,
      eventEndTime: event.eventEndTime,
      eventManagerId: event.eventManagerId,
      eventLocation: event.eventLocation,
      latitude: event.latitude,
      longitude: event.longitude,
      customLocation: event.customLocation,
      customRecomend: event.customRecomend,
      recomendByContactNo: event.recomendByContactNo,
      organizerName: event.organizerName,
      organizerContactNo: event.organizerContactNo,
      otherGuest: event.otherGuest,
      guestTypeID: event.guestTypeID,
      teamInfoId: event.teamInfoId,
    );
    await remoteDataSource.addEvent(model);
  }

  @override
  Future<ApiResponse<void>> deleteEvent(int eventId) async {
    try {
      return await remoteDataSource.deleteEvent(eventId);
    } catch (e) {
      if (!await networkInfo.isConnected) {
        throw NoInternetException();
      }
      rethrow;
    }
  }

  @override
  Future<ApiResponse<void>> updateEvent(EventEntity event) async {
    final model = EventModel(
      id: event.id,
      title: event.title,

      priority: event.priority,

      photoLoc: event.photoLoc,
      pdfLoc: event.photoLoc,
      voiceDoc: event.voiceDoc,
      workStatusID: event.workStatusID,
      eventDate: event.eventDate,
      eventTime: event.eventTime,
      eventEndTime: event.eventEndTime,
      eventManagerId: event.eventManagerId,
      eventLocation: event.eventLocation,
      latitude: event.latitude,
      longitude: event.longitude,
      customLocation: event.customLocation,
      customRecomend: event.customRecomend,
      recomendByContactNo: event.recomendByContactNo,
      organizerName: event.organizerName,
      organizerContactNo: event.organizerContactNo,
      otherGuest: event.otherGuest,
      guestTypeID: event.guestTypeID,
      teamInfoId: event.teamInfoId,
    );
    try {
      return await remoteDataSource.updateEvent(model);
    } catch (e) {
      if (!await networkInfo.isConnected) {
        throw NoInternetException();
      }
      rethrow;
    }
  }
}
