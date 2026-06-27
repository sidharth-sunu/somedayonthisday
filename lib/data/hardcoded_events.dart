import '../models/historical_event.dart';

final Map<String, List<HistoricalEvent>> hardcodedEvents = {
  // Key format: "month-day"
  '6-23': [
    HistoricalEvent(
      year: 1894,
      description:
          'The International Olympic Committee is founded at the Sorbonne in Paris.',
    ),
    HistoricalEvent(
      year: 1941,
      description:
          'Germany launches Operation Barbarossa against the Soviet Union.',
    ),
    HistoricalEvent(
      year: 2001,
      description: 'SAS captain Rankin retires (example event).',
    ),
  ],
  '6-24': [
    HistoricalEvent(
      year: 1497,
      description:
          'Vasco da Gama arrives at the Indian city of Calicut, opening a sea route from Europe to Asia.',
    ),
    HistoricalEvent(
      year: 1859,
      description: 'Big Ben chimed for the first time in London.',
    ),
    HistoricalEvent(
      year: 2010,
      description:
          'The 2010 FIFA World Cup officially opens in South Africa.',
    ),
  ],
  '6-25': [
    HistoricalEvent(
      year: 1876,
      description:
          'The Battle of the Little Bighorn takes place in the Montana Territory.',
    ),
    HistoricalEvent(
      year: 1950,
      description: 'The Korean War begins as North Korean troops cross the 38th parallel.',
    ),
    HistoricalEvent(
      year: 1991,
      description:
          'Croatia and Slovenia declare independence from Yugoslavia.',
    ),
  ],
  '6-26': [
    HistoricalEvent(
      year: 1945,
      description:
          'The United Nations Charter is signed in San Francisco.',
    ),
    HistoricalEvent(
      year: 1963,
      description:
          'The first woman reaches the summit of Mount Everest, Junko Tabei of Japan.',
    ),
    HistoricalEvent(
      year: 2015,
      description:
          'Tropical Storm Bill becomes the earliest Atlantic tropical storm on record.',
    ),
  ],
  '6-27': [
    HistoricalEvent(
      year: 1967,
      description:
          'The United States Supreme Court rules that a state cannot require racial segregation on buses.',
    ),
    HistoricalEvent(
      year: 1997,
      description: 'The Russian space station Mir re-enters the Earth’s atmosphere.',
    ),
    HistoricalEvent(
      year: 2018,
      description:
          'The first-ever camel beauty contest is canceled in Saudi Arabia after protests.',
    ),
  ],
};
