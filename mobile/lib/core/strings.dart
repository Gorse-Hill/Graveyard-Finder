/// User-facing text. English is wired in this slice.
///
/// Somali strings approved by the client are kept in [SomaliApproved] so they
/// can be wired in once the locale switch exists. Strings marked TODO still need
/// a Somali translation and native review.
class Strings {
  static const appTitle = 'Graveyard Locator';
  static const saveGrave = 'Save a Grave';
  static const findMemorial = 'Find Family Memorial';
  static const takePhoto = 'Take Photo';
  static const nameLabel = 'Name of the person';
  static const locating = 'Finding the location...';
  static const locationOff = 'Turn on location for this app.';
  static const save = 'Save';
  static const done = 'Done';
  static const showFamilyCard = 'Show Family Card';
  static const familyCard = 'Family Card';
  static const waitingForConnection = 'Saved, waiting for connection';

  static String graveSaved(String name) =>
      "$name's grave location has been saved.";
}

class SomaliApproved {
  static const graveSaved = 'Goobta qabriga waa la kaydiyey';
  static const needsAttention = 'Wuxuu u baahan yahay fiiro gaar ah';
  static const caretakerVisited = 'Ilaaliyaha ayaa booqday';
  static const placeFlowers = 'Ubax ii dhig qabriga';
  static const requestReceived =
      'Codsigaaga waa la helay. Warbixin ayaad heli doontaa markay shaqadu dhamaystirmayso.';
  static const familyCard = 'Kaadhka qoyska';
}

/// Family guide printed on the back of the Family Card and shown on the card screen.
/// Somali text goes to the native reviewer with the other strings before the pilot.
class FamilyGuideText {
  static const titleEn = 'How to find your loved one\u2019s grave';
  static const stepsEn = [
    'Scan the QR code on the front of this card with your phone camera.',
    'The memorial page opens with the name and photos.',
    'Tap Directions. Your phone map opens at the grave.',
    'At the cemetery, match the photo with the graves around you.',
    'If the page says not found, the record is still uploading. Try again later.',
  ];
  static const noteEn =
      'Directions need a phone signal. Save the page before you travel if the cemetery has weak signal.';

  static const titleSo = 'Sida loo helo qabriga qofkaaga';
  static const stepsSo = [
    'Kamarada telefoonkaaga ku sawir QR koodka ku yaal wejiga hore ee kaarkan.',
    'Bogga xusuusta ayaa furmaya, wuxuuna muujinayaa magaca iyo sawirrada.',
    'Taabo Hagitaan. Khariidadda telefoonkaaga ayaa furmaysa meesha qabriga.',
    'Marka aad xabaalaha gaarto, sawirka ku barbar dhig qabuuraha ku hareeraysan.',
    'Haddii bogga uu leeyahay lama helin, diiwaanku wali waa soo kacayaa. Dib u day mar kale.',
  ];
  static const noteSo =
      'Hagitaanku wuxuu u baahan yahay shabakad. Bogga kaydso ka hor intaadan safarin haddii xabaalaha shabakadu liidato.';
}
