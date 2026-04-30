#include <Keypad.h>

const uint8_t LEDS = 12;
const uint8_t ROWS = 4;
const uint8_t COLS = 4;

char keys[ROWS][COLS] = {
  { '1', '2', '3', 'A' },
  { '4', '5', '6', 'B' },
  { '7', '8', '9', 'C' },
  { '*', '0', '#', 'D' }
};

uint8_t ledPins[LEDS] = { 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 28, 27 };
bool ledState[LEDS] = { false };

uint8_t rowPins[ROWS] = { 26, 22, 21, 20 };
uint8_t colPins[COLS] = { 19, 18, 17, 16 };

Keypad keypad = Keypad(makeKeymap(keys), rowPins, colPins, ROWS, COLS);

void setup() {
  for (uint8_t i = 0; i < LEDS; i++) {
    pinMode(ledPins[i], OUTPUT);
    digitalWrite(ledPins[i], LOW);
  }
}

void toggleLED(uint8_t index) {
  ledState[index] = !ledState[index];
  digitalWrite(ledPins[index], ledState[index]);
}

void loop() {
  char key = keypad.getKey();

  if (key != NO_KEY) {
    if (key >= '1' && key <= '8') {
      toggleLED(key - '1');
    }

    switch (key) {
      case '9':
        for (uint8_t i = 0; i < 8; i++) {
          ledState[i] = true;
          digitalWrite(ledPins[i], HIGH);
        }
        break;
      case '0':
        for (uint8_t i = 0; i < 8; i++) {
          ledState[i] = false;
          digitalWrite(ledPins[i], LOW);
        }
        break;
      case 'A': toggleLED(8); break;
      case 'B': toggleLED(9); break;
      case 'C': toggleLED(10); break;
      case 'D': toggleLED(11); break;
      case '*':
        for (uint8_t i = 8; i < 12; i++) {
          ledState[i] = true;
          digitalWrite(ledPins[i], HIGH);
        }
        break;
      case '#':
        for (uint8_t i = 8; i < 12; i++) {
          ledState[i] = false;
          digitalWrite(ledPins[i], LOW);
        }
        break;
    }
  }

  delay(50);
}
