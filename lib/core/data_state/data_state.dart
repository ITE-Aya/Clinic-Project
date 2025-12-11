part 'data_status.dart';


class DataState<T> {

  final T? data;
  final String message;
  final DataStatus status;

  const DataState({
    this.data,
    this.message = '',
    this.status = DataStatus.init
  });

  @override
  String toString() {
    return """DataState<$T>
status : $status
data : $data
message : $message    
""";
  }

  // no need to dartz any more
  B? fold<B>(B Function(String message) fail,B Function(T data) success){
    if(status.isError){
      return fail(this.message);
    }else if(status.isSuccess){
      return success(data as T);
    }
    return null;
  }

}
