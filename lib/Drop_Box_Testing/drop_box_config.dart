
//THIS IS MY Credentials , replace with yours
class DropboxConfig {
  static const appKey = "cqxeakf2od9331d";
  static const appSeciret="o6z55n3rryjoxcn";
  static const refreshToken = "RZvaAZjA7hAAAAAAAAAAAY5YG43cgTrRSK0978rTn_-Pi47J6CO5lpC1_heJOQrv";
}

///DROP BOX ADMIN PANNEL =>https://www.dropbox.com/home
///DROP BOX DEVELOPER CONSOLE URL => https://www.dropbox.com/developers/console


///TO GET REFRESH TOKEN

///run this command from terminal of project directory

  /// curl https://api.dropboxapi.com/oauth2/token \
  /// -d code=YOUR_ACCESS_CODE \
  /// -d grant_type=authorization_code \
  /// -d client_id=YOUR_App_KEY \
  /// -d client_secret=YOUR_APP_SECRET


/// 1.code is access code , will get from this 
     /// lunch this url from browser then will get access code => https://www.dropbox.com/oauth2/authorize?client_id=YOUR_App_KEY&response_type=code&token_access_type=offline
/// 2.client_id is app KEY from dropbox developer console
/// 3.client_secret is app secret from dropbox developer console

