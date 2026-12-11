class ApiEndPoint {
  static const String steamBaseUrl = 'https://api.steampowered.com';
  static const String steamOwnedGames = '/IPlayerService/GetOwnedGames/v1/';
  static const String steamResolveVanity = '/ISteamUser/ResolveVanityURL/v1/';

  static String steamCover(int appId) =>
      'https://cdn.akamai.steamstatic.com/steam/apps/$appId/library_600x900.jpg';
}
