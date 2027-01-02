# Solar 2 — हिन्दी

Solar 2 का यह हिन्दी अनुवाद गेम के मेनू, सेटिंग्स, निर्देश और मिशन के पाठ हिन्दी में उपलब्ध कराता है। यह पहले से स्थापित Solar 2 के लिए समुदाय द्वारा बनाया गया अनौपचारिक प्रारंभिक भाषा पैक है। देवनागरी में जुड़े अक्षरों और शब्दों को दिखाने के लिए इसमें विशेष फ़ॉन्ट फ़ाइलें शामिल हैं।

**हिन्दी · v001 · `hi`**

- [![Solar2-Hindi-v001.zip — downloads](https://img.shields.io/github/downloads/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/v0.3.0/Solar2-Hindi-v001.zip?label=Downloads&logo=github)](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/releases/download/v0.3.0/Solar2-Hindi-v001.zip)
- [INSTALL.txt](INSTALL.txt) · [Installation (English)](INSTALL.en.txt)
- [TRANSLATIONS.csv](TRANSLATIONS.csv)

## INSTALL.txt

Solar 2: Cosmic Rosetta — हिन्दी v001

Solar 2 — हिन्दी

यह समुदाय द्वारा तैयार किया गया प्रारंभिक अनुवाद है, कोई स्वतंत्र गेम नहीं। इसके लिए Solar 2 की पहले से स्थापित प्रति चाहिए। परियोजना के स्वामी ने Windows पर परीक्षण के अच्छे परिणाम बताए हैं; गेम के सभी पाठों के प्रदर्शन, अन्य प्लेटफ़ॉर्म और संस्करणों तथा मातृभाषी वक्ताओं की समीक्षा की पूरी पुष्टि अभी बाकी है।

1. गेम पूरी तरह बंद करें। Documents/My Games/Solar2/config.txt और यदि पहले से मौजूद हो तो Content/Languages/strung.hi.txt का बैकअप लें। Documents फ़ोल्डर किसी अन्य स्थान पर भी हो सकता है। Content/Fonts/Venus_10.xnb, Venus_12.xnb, Venus_14.xnb और Venus_30.xnb नाम की चारों मूल फ़ॉन्ट फ़ाइलों का भी बैकअप लें।
2. ZIP खोलें और उसके Content फ़ोल्डर को गेम के इंस्टॉलेशन में Solar2.exe के पास मौजूद Content फ़ोल्डर में मिलाएँ। मूल Content/Languages/strung.en.txt फ़ाइल सुरक्षित रखें।
3. config.txt की मौजूदा AvailableLanguages पंक्ति में hi जोड़ें। en और बाकी ज़रूरी भाषा कोड बनाए रखें। कोड के बीच कॉमा लगाएँ, जैसे AvailableLanguages=en, fr, de, hi. दूसरी AvailableLanguages पंक्ति न बनाएँ।
4. गेम शुरू करें, सेटिंग्स में हिन्दी चुनें और परिवर्तन लागू करें। ज़रूरत पड़ने पर गेम बंद करें, config.txt में Language=hi सेट करें, फ़ाइल सहेजें और गेम फिर से शुरू करें।

फ़ॉन्ट संगतता: यह पैक चार साझा Venus फ़ॉन्ट फ़ाइलें बदलता है। हिन्दी पाठ विशेष रूप से तैयार किए गए शब्द-चिह्नों द्वारा दिखाया जाता है। फ़ॉन्ट बदलने वाले एक से अधिक पैक एक साथ स्थापित न करें; दूसरे ऐसे पैक पर जाने से पहले मूल फ़ॉन्ट फ़ाइलें वापस रखें। अलग-अलग विशेष फ़ॉन्ट पैक साथ चलने की पुष्टि नहीं है।

हटाने के लिए: गेम बंद करें, Language=en सेट करें और Content/Languages/strung.hi.txt हटाएँ या उसकी पुरानी बैकअप प्रति बहाल करें। hi को AvailableLanguages से तभी हटाएँ जब कोई अन्य स्थापित अनुवाद इसका उपयोग न करता हो। en और अन्य भाषाएँ रहने दें; मूल अंग्रेज़ी भाषा फ़ाइल कभी न हटाएँ। चारों मूल Venus फ़ॉन्ट बैकअप से बहाल करें। config.txt सहेजें और गेम फिर से शुरू करें।

यदि हिन्दी दिखाई नहीं देती तो config.txt और strung.hi.txt का स्थान, एकमात्र AvailableLanguages पंक्ति तथा Language सेटिंग जाँचें। गलत अनुवाद, कटे हुए पाठ या गायब अक्षर की सूचना GitHub पर दें और पैक संस्करण, गेम संस्करण, ऑपरेटिंग सिस्टम तथा संभव हो तो स्क्रीनशॉट शामिल करें।

https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs


हिन्दी मातृभाषा वाले खिलाड़ियों और हिन्दी व अंग्रेज़ी दोनों अच्छी तरह जानने वाले स्वयंसेवकों का स्वागत है। प्रोग्रामिंग जानना ज़रूरी नहीं है। GitHub पर गलत अनुवाद, अधिक सहज शब्दावली और गेम में पाठ के प्रदर्शन की समस्याएँ बताकर योगदान दे सकते हैं। [GitHub Issues](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/issues/new?template=translation-correction.md) · [GitHub pull requests](https://github.com/ktastic7/Solar-2-Cosmic-Rosetta-Language-Packs/pulls) · [CONTRIBUTING.md](../../CONTRIBUTING.md)
