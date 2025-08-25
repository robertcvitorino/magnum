sealed class PostEvent {
  const PostEvent();
}

class GetPostEvent extends PostEvent {
  int page;
  GetPostEvent({required this.page});
}

class GetPostDetailsEvent extends PostEvent {
  String userId;
  GetPostDetailsEvent({required this.userId});
}

