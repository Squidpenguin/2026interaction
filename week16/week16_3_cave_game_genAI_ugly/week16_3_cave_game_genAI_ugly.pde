//week16_3_cave_game_genAI_ugly
//我想模仿皮克敏，地下洞窟的移動，有多層的前景會往後移
//我利用 Processing 先寫出了背景層、皮克敏、前景層
//程式如下，請幫我看看，如何修改前景層，不要太單調。
//最好加上函式包起來，讓 void draw() 不要太多行。
//給長方形，得到長方形 or 變形一下

//模仿自 week16_3_cave_game_many_layers_noise
//模仿皮克敏地下洞窟的多層視差移動
void setup() {
  size(600, 400);
  noStroke();
}

void draw() {
  background(#0646C4);
  drawBackground();
  drawPikmin();
  drawForeground();
}

// 遠方背景
void drawBackground() {
  fill(#675AFF); // 比較遠的背景，先畫
  float shift2 = frameCount % 350 / 5.0; // 往左移較慢
  for (int i = 0; i < 10; i++) {
    rect(i * 70 - shift2, 150, 40, 150);
  }
}

// 皮克敏
void drawPikmin() {
  fill(#FF0818); ellipse(250, 250, 18, 38);
  fill(#FFDD2E); ellipse(220, 250, 18, 38);
  fill(#0017FF); ellipse(190, 250, 18, 38);
  fill(#D502E5); ellipse(160, 250, 23, 43);
}

// 比較近的前景（加入 noise 與變形，讓它不要太單調）
void drawForeground() {
  fill(#231C74);
  int shift = frameCount % 70; // 往左移的位移量
  int step = frameCount / 70;  // 記錄移動了幾格，讓 noise 可以連續接續
  
  for (int i = 0; i < 10; i++) {
    float x = i * 70 - shift;
    // 用 noise 產生高低起伏的變化，避免每根長方形都一模一樣
    float h = 120 + noise((i + step) * 0.5) * 120;
    float y = height - h; // 貼齊畫面底部往上長
    
    // 畫出稍微變形的長方形（例如寬度微調，或加上底部梯形感）
    float w = 50 + (i % 2) * 10;
    rect(x, y, w, h, 8, 8, 0, 0); // 上方兩個角稍微圓角化
  }
}
