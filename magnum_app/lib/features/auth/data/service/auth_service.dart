import 'package:magnum_app/core/shared/storage_preferences.dart';

class TokenController {
  IFlutterStorage flutterStorage;
  String? _token;
  String? _refreshToken;
  String? _url;
  DateTime? _expiresIn;

  TokenController({required this.flutterStorage});

  get token => _token;
  get refreshToken => _refreshToken;
  get url => _url;
  get expiresIn => _expiresIn;

  set setToken(String token) => _token = token;
  set setRefreshToken(String refreshToken) => _refreshToken = refreshToken;
  set setUrl(String url) => _url = url;
  set setExpiresIn(DateTime expiresIn) => _expiresIn = expiresIn;

  Future saveLocalStorage(dynamic success) async {
    try {
      await flutterStorage.write(key: 'url', value: success['url'].toString());
      await flutterStorage.write(
        key: 'token',
        value: success['access_token'].toString(),
      );
      await flutterStorage.write(
        key: 'refresh_token',
        value: success['refresh_token'].toString(),
      );
      await flutterStorage.write(
        key: 'expires_in',
        value:
            DateTime.now()
                .add(Duration(seconds: success['expires_in'] as int))
                .toString(),
      );
      _saveInMemory(success);
    } catch (e) {
      deleteAllLocalStorage();
    }
  }

  deleteLocalStorage() async {
    await flutterStorage.delete(key: 'url');
    await flutterStorage.delete(key: 'token');
    await flutterStorage.delete(key: 'refresh_token');
    await flutterStorage.delete(key: 'expires_in');
  }

  deleteAllLocalStorage() async {
    _token = null;
    _refreshToken = null;
    _url = null;
    _expiresIn = null;
    await flutterStorage.deleteAll();
  }

  isValidationToken() {
    final tokenExpiration = _expiresIn!.difference(DateTime.now()).inHours;

    return tokenExpiration <= 0;
  }

  isLogged() {
    return _token != null;
  }

  readLocalStorage() async {
    _token = await flutterStorage.read(key: 'token');
    _refreshToken = await flutterStorage.read(key: 'refresh_token');
    _url = await flutterStorage.read(key: 'url');
    _expiresIn =
        await flutterStorage.read(key: 'expires_in') != null
            ? DateTime.parse(await flutterStorage.read(key: 'expires_in'))
            : null;
  }

  _saveInMemory(dynamic success) {
    _token = success['access_token'].toString();
    _refreshToken = success['refresh_token'].toString();
    _url = success['url'].toString();
    _expiresIn = DateTime.now().add(
      Duration(seconds: success['expires_in'] as int),
    );
  }
}
