//week16_4_cave_game_genAI_after_example_pikmin
//給一個美術設計的範例圖，請它嘗試學習、模仿前端美術設計
//模仿 Pikmin Bloom 地下洞窟：青藍漸層、遠方洞口微光、垂墜鐘乳石、發光水晶、剪影蕨類與捲曲藤蔓

//下面是生成的程式
//week16_3_cave_game_blue_cave
//模仿皮克敏地下洞窟：藍色光影、多層視差、水晶與植物
void setup() {
  size(600, 400);
  noStroke();
}

void draw() {
  drawGradientBackground(); // 1. 藍綠→亮藍→深藍漸層背景與洞窟遠景微光
  drawFarCaveAndOpenings(); // 2. 遠方岩壁、石柱與發亮洞口
  drawHangingStalactites(); // 3. 頂部垂墜鐘乳石
  drawMidgroundRocks();     // 4. 中景山丘、小水晶與地面藍光
  drawPikminSquad();        // 5. 皮克敏小隊（帶上下跑步起伏與花朵）
  drawForegroundCave();     // 6. 近景不規則岩壁剪影、大發光水晶與熱帶植物
}

// 1. 藍色漸層背景
void drawGradientBackground() {
  color cTop = color(#073B5C);    // 洞窟頂部深青藍
  color cMid = color(#1473C4);    // 中段明亮寶石藍
  color cBot = color(#0B89E0);    // 底部受水晶映照的亮藍

  for (int y = 0; y < height; y++) {
    float t = map(y, 0, height, 0, 1);
    color c;
    if (t < 0.55) {
      c = lerpColor(cTop, cMid, map(t, 0, 0.55, 0, 1));
    } else {
      c = lerpColor(cMid, cBot, map(t, 0.55, 1, 0, 1));
    }
    stroke(c);
    line(0, y, width, y);
  }
  noStroke();

  // 遠方散落的柔和洞口亮光（模仿範例圖中的淺藍色圓洞背景）
  fill(130, 210, 255, 55);
  ellipse(140, 170, 95, 145);
  ellipse(430, 190, 210, 120);
}

// 2. 遠方洞窟岩壁與大石柱（視差最慢）
void drawFarCaveAndOpenings() {
  float scroll = frameCount * 0.35;
  
  // 遠方岩柱剪影
  fill(12, 68, 128, 190);
  int spacing = 220;
  float offset = scroll % spacing;
  for (int i = -1; i < 4; i++) {
    float x = i * spacing - offset + 80;
    beginShape();
    vertex(x - 35, 0);
    vertex(x - 20, 120);
    vertex(x - 45, 250);
    vertex(x - 65, height);
    vertex(x + 70, height);
    vertex(x + 40, 240);
    vertex(x + 18, 110);
    vertex(x + 30, 0);
    endShape(CLOSE);
  }
}

// 3. 頂部鐘乳石（模仿範例圖深青藍色的垂墜感）
void drawHangingStalactites() {
  float scroll = frameCount * 0.6;
  fill(#0A4A63);
  beginShape();
  vertex(0, 0);
  for (int x = 0; x <= width; x += 15) {
    float n = noise((x + scroll) * 0.025 + 12);
    float len = 18 + pow(n, 2.2) * 115;
    vertex(x, len);
  }
  vertex(width, 0);
  endShape(CLOSE);

  // 第二層較深的前景鐘乳石
  float scroll2 = frameCount * 0.9;
  fill(#06314A);
  beginShape();
  vertex(0, 0);
  for (int x = 0; x <= width; x += 22) {
    float n = noise((x + scroll2) * 0.03 + 77);
    float len = (n > 0.45) ? (n - 0.45) * 180 : 12;
    vertex(x, len);
  }
  vertex(width, 0);
  endShape(CLOSE);
}

// 4. 中景起伏岩壁與遠方發光小水晶
void drawMidgroundRocks() {
  float scroll = frameCount * 0.8;
  fill(#0D5AA6);
  beginShape();
  vertex(0, height);
  for (int x = 0; x <= width; x += 14) {
    float n = noise((x + scroll) * 0.015 + 30);
    float y = 245 + n * 55;
    vertex(x, y);
  }
  vertex(width, height);
  endShape(CLOSE);

  // 在中景岩壁上點綴發光小水晶
  int spacing = 190;
  float offset = scroll % spacing;
  for (int i = -1; i < 5; i++) {
    float x = i * spacing - offset + 90;
    float y = 245 + noise((x + scroll) * 0.015 + 30) * 55;
    drawMiniCrystal(x, y + 6);
  }

  // 洞窟地面藍光霧氣
  fill(20, 165, 255, 60);
  rect(0, 290, width, 110);
}

void drawMiniCrystal(float x, float y) {
  fill(100, 245, 255, 50);
  ellipse(x, y - 6, 36, 36);
  fill(#64F7FF);
  triangle(x - 6, y, x, y - 18, x + 5, y);
  triangle(x + 2, y, x + 9, y - 12, x + 13, y);
}

// 5. 皮克敏小隊（帶花朵/葉子與跑步上下彈跳動畫）
void drawPikminSquad() {
  float groundY = 318;
  // 紅、黃、藍、紫（保留原本四色，並加上走路起伏）
  drawOnePikmin(255, groundY, #FF3232, 18, 34, 0.0, true);   // 紅皮克敏
  drawOnePikmin(220, groundY, #FFE135, 18, 34, 1.2, false);  // 黃皮克敏
  drawOnePikmin(185, groundY, #1C5BFF, 18, 34, 2.5, true);   // 藍皮克敏
  drawOnePikmin(148, groundY, #C825E8, 24, 40, 3.8, true);   // 紫皮克敏
}

void drawOnePikmin(float x, float baseY, color c, float w, float h, float phase, boolean hasFlower) {
  float bounce = abs(sin(frameCount * 0.16 + phase)) * 7;
  float y = baseY - bounce;

  // 腳下淡淡的光影
  fill(0, 40, 90, 60);
  ellipse(x, baseY + h * 0.45, w * 1.1, 6);

  // 頭頂莖
  stroke(#3FD968);
  strokeWeight(2);
  noFill();
  float stemTopX = x - 3;
  float stemTopY = y - h * 0.95;
  bezier(x, y - h * 0.45, x - 2, y - h * 0.75, x - 6, y - h * 0.85, stemTopX, stemTopY);
  noStroke();

  // 花朵或葉子
  if (hasFlower) {
    fill(#FFC2D9);
    ellipse(stemTopX - 3, stemTopY, 7, 7);
    ellipse(stemTopX + 3, stemTopY, 7, 7);
    ellipse(stemTopX, stemTopY - 3, 7, 7);
    fill(#FFF066);
    ellipse(stemTopX, stemTopY, 4, 4);
  } else {
    fill(#5BE877);
    ellipse(stemTopX - 4, stemTopY, 9, 5);
  }

  // 身體與頭
  fill(c);
  ellipse(x, y, w, h);
  // 小眼睛
  fill(255);
  ellipse(x + w * 0.18, y - h * 0.18, 4, 4);
  fill(0);
  ellipse(x + w * 0.22, y - h * 0.18, 2, 2);
}

// 6. 近景不規則岩壁剪影 + 大發光水晶 + 洞窟植物
void drawForegroundCave() {
  float scroll = frameCount * 1.8;

  // 先畫植物與大水晶（讓底座微微嵌入岩壁）
  int spacing = 185;
  float offset = scroll % spacing;
  int baseIndex = floor(scroll / spacing);

  for (int i = -1; i < 5; i++) {
    int idx = baseIndex + i;
    float baseX = i * spacing - offset + 40;
    float rockY = 328 + noise((baseX + scroll) * 0.02 + 100) * 35;

    if (idx % 2 == 0) {
      drawGlowingCrystalCluster(baseX, rockY + 12);
    } else {
      drawCaveFoliage(baseX, rockY + 10);
    }
  }

  // 前景深藍色尖銳岩壁剪影
  fill(#0A335C);
  beginShape();
  vertex(0, height);
  for (int x = 0; x <= width; x += 10) {
    float n = noise((x + scroll) * 0.02 + 100);
    // 尖銳石筍造型
    float spike = (n > 0.62) ? (n - 0.62) * 180 : 0;
    float y = 338 + n * 28 - spike;
    vertex(x, y);
  }
  vertex(width, height);
  endShape(CLOSE);
}

// 多面體發光水晶簇
void drawGlowingCrystalCluster(float x, float y) {
  // 柔和脈動光暈
  float pulse = 1.0 + sin(frameCount * 0.06 + x * 0.05) * 0.1;
  fill(70, 235, 255, 32);
  ellipse(x, y - 22, 85 * pulse, 85 * pulse);
  fill(140, 250, 255, 55);
  ellipse(x, y - 20, 48 * pulse, 48 * pulse);

  // 左側水晶
  fill(#25A8D9);
  beginShape();
  vertex(x - 16, y);
  vertex(x - 22, y - 22);
  vertex(x - 12, y - 34);
  vertex(x - 4, y - 18);
  vertex(x - 4, y);
  endShape(CLOSE);

  // 中央主水晶
  fill(#5AF2FF);
  beginShape();
  vertex(x - 8, y);
  vertex(x - 11, y - 30);
  vertex(x, y - 48);
  vertex(x + 11, y - 28);
  vertex(x + 8, y);
  endShape(CLOSE);

  // 中央主水晶的亮面切面
  fill(#BFFFFF);
  beginShape();
  vertex(x - 2, y);
  vertex(x - 5, y - 29);
  vertex(x, y - 48);
  vertex(x + 3, y - 26);
  endShape(CLOSE);

  // 右側小水晶
  fill(#1F92C7);
  beginShape();
  vertex(x + 6, y);
  vertex(x + 12, y - 20);
  vertex(x + 22, y - 26);
  vertex(x + 18, y);
  endShape(CLOSE);
}

// 洞窟剪影植物（蕨類與捲曲藤蔓）
void drawCaveFoliage(float x, float y) {
  fill(#0B3A57);
  // 放射狀蕨類葉片
  for (int a = -3; a <= 3; a++) {
    pushMatrix();
    translate(x, y);
    rotate(a * 0.36);
    beginShape();
    vertex(0, 0);
    vertex(-4, -18);
    vertex(0, -38 + abs(a) * 4);
    vertex(4, -18);
    endShape(CLOSE);
    popMatrix();
  }

  // 範例圖中可愛的捲曲藤蔓剪影
  stroke(#0B3A57);
  strokeWeight(3);
  noFill();
  beginShape();
  vertex(x - 20, y);
  bezierVertex(x - 26, y - 20, x - 35, y - 35, x - 22, y - 38);
  bezierVertex(x - 12, y - 40, x - 14, y - 28, x - 21, y - 29);
  endShape();
  noStroke();
}
