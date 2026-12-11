// Family guide shown on the memorial page and printed on the back of the Family Card.
// Somali text goes to the native reviewer with the other strings before the pilot.
export const familyGuide = {
  en: {
    title: 'How to find your loved one’s grave',
    steps: [
      'Scan the QR code on the front of this card with your phone camera.',
      'The memorial page opens with the name and photos.',
      'Tap Directions. Your phone map opens at the grave.',
      'At the cemetery, match the photo with the graves around you.',
      'If the page says not found, the record is still uploading. Try again later.',
    ],
    note: 'Directions need a phone signal. Save the page before you travel if the cemetery has weak signal.',
  },
  so: {
    title: 'Sida loo helo qabriga qofkaaga',
    steps: [
      'Kamarada telefoonkaaga ku sawir QR koodka ku yaal wejiga hore ee kaarkan.',
      'Bogga xusuusta ayaa furmaya, wuxuuna muujinayaa magaca iyo sawirrada.',
      'Taabo Hagitaan. Khariidadda telefoonkaaga ayaa furmaysa meesha qabriga.',
      'Marka aad xabaalaha gaarto, sawirka ku barbar dhig qabuuraha ku hareeraysan.',
      'Haddii bogga uu leeyahay lama helin, diiwaanku wali waa soo kacayaa. Dib u day mar kale.',
    ],
    note: 'Hagitaanku wuxuu u baahan yahay shabakad. Bogga kaydso ka hor intaadan safarin haddii xabaalaha shabakadu liidato.',
  },
} as const
