//week11_1_arduino_joystick_analogRead_A0_A1
//要把joystick的A0,A1接起來 讀資料
void setup() {
  
}

void loop() {
  int x = analogRead(A0); //讀入 x 座標
  int y = analogRead(A1); //讀入 y 座標
  tone(8,x); //會把 x 的值 直接很吵的輸出
}
