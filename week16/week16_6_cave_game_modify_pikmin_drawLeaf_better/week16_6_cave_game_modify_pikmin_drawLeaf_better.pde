//week16_6_cave_game_modify_pikmin_drawLeaf_better
//修改自 week16_5_cave_game_solve_drawRocks_y_problem
//看結果，腳很不自然，需要修改
//Q: 其實根本就不需要腳，就有在動的效果，但是葉子會晃動。
//可是目前畫出來非常的不真實，可以修改嗎?
//AI: 我看了您提供的影片，確實可以把腳的動畫拿掉。
//原本的遊戲透過背景與前景的不斷移動，就已經有很自然的前進效果。
//仔細觀察影片中的皮克敏，我發現有幾個地方值得修改:
// - 葉片: 不是水平的橢圓形，而是細長、有弧度、兩端尖尖的葉子，向後飄動。
// - 頭上的莖: 比較細長，而且向後彎曲，會連同葉子一起晃動。
// - 身體: 頭比較大、身體比較小，並帶有一些圓潤的立體感。
// - 眼睛: 朝向右方，帶有白色眼球和黑色瞳孔。
// - 動畫: 不必畫腳，身體稍微上下浮動，再搭配葉片晃動，就可以營造移動感。
// - 角色差異: 紅色皮克敏有尖鼻子，黃色有大耳朵，紫色的身體比較胖。

void setup() {
  size(600, 400);
  noStroke();
}

void draw() {
  drawGradientBackground(); // 1. 藍綠→亮藍→深藍漸層背景與洞窟遠景微光
  drawFarCaveAndOpenings(); // 2. 遠方岩壁、石柱與發亮洞口
  drawHangingStalactites(); // 3. 頂部垂墜鐘乳石
  drawMidgroundRocks();     // 4. 中景山丘、小水晶與地面藍光
  drawPikminSquad();        // 5. 皮克敏小隊（新版：頭大身小、特徵差異、向後飄動葉片）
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

  // 遠方散落的柔和洞口亮光
  fill(130, 210, 255, 55);
  ellipse(140, 170, 95, 145);
  ellipse(430, 190, 210, 120);
}

// 2. 遠方洞窟岩壁與大石柱（視差最慢）
void drawFarCaveAndOpenings() {
  float scroll = frameCount * 0.35;
 
  fill(12, 68, 128, 190);
  int spacing = 220;
  float offset = scroll % spacing;
  for (int i = -1; i < 4; i++) {
    float x = i * spacing - offset + 80;
    beginShape();
    vertex(x - 35, -10);
    vertex(x - 20, 120);
    vertex(x - 45, 250);
    vertex(x - 65, height + 10);
    vertex(x + 70, height + 10);
    vertex(x + 40, 240);
    vertex(x + 18, 110);
    vertex(x + 30, -10);
    endShape(CLOSE);
  }
}

// 3. 頂部鐘乳石
void drawHangingStalactites() {
  float scroll = frameCount * 0.6;
  fill(#0A4A63);
  beginShape();
  vertex(0, -10);
  for (int x = 0; x <= width; x += 15) {
    float n = noise((x + scroll) * 0.025 + 12);
    float len = 18 + pow(n, 2.2) * 115;
    vertex(x, len);
  }
  vertex(width, -10);
  endShape(CLOSE);

  float scroll2 = frameCount * 0.9;
  fill(#06314A);
  beginShape();
  vertex(0, -10);
  for (int x = 0; x <= width; x += 22) {
    float n = noise((x + scroll2) * 0.03 + 77);
    float len = (n > 0.45) ? (n - 0.45) * 180 : 12;
    vertex(x, len);
  }
  vertex(width, -10);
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
    drawMiniCrystal(x, y + 14);
  }

  // 洞窟地面藍光霧氣
  fill(20, 165, 255, 60);
  rect(0, 290, width, 110);
}

void drawMiniCrystal(float x, float y) {
  fill(100, 245, 255, 50);
  ellipse(x, y - 10, 36, 36);
  fill(#64F7FF);
  triangle(x - 6, y, x, y - 24, x + 5, y);
  triangle(x + 2, y, x + 9, y - 18, x + 13, y);
}

// 5. 皮克敏小隊（依圖片修改需求重製：無腳、上下浮動、特徵差異、向後彎曲莖與尖葉）
void drawPikminSquad() {
  float groundY = 316;
  // 參數：x, baseY, 顏色, 頭部大小, 身體寬, 身體高, 相位, 種類(0紅/1黃/2藍/3紫), 是否有花
  drawOnePikmin(265, groundY, #FF3232, 19, 13, 18, 0.0, 0, true);   // 紅皮克敏（尖鼻子、花朵）
  drawOnePikmin(225, groundY, #FFE135, 19, 13, 18, 1.3, 1, false);  // 黃皮克敏（大耳朵、葉片）
  drawOnePikmin(185, groundY, #1C5BFF, 19, 13, 18, 2.6, 2, false);  // 藍皮克敏（葉片）
  drawOnePikmin(142, groundY, #C825E8, 22, 22, 23, 3.9, 3, true);   // 紫皮克敏（較胖身體、花朵）
}

void drawOnePikmin(float x, float baseY, color c, float headSize, float bodyW, float bodyH, float phase, int type, boolean hasFlower) {
  // 身體微微上下浮動營造移動感（無腳設計）
  float bounce = abs(sin(frameCount * 0.16 + phase)) * 5.5;
  float bodyY = baseY - bounce;
  float headY = bodyY - bodyH * 0.55 - headSize * 0.25;

  // 腳下柔和投影（隨跳動微微縮放）
  fill(0, 35, 80, 55);
  ellipse(x, baseY + bodyH * 0.45, bodyW * (1.15 - bounce * 0.03), 5);

  // 1. 頭上細長且向後彎曲的莖（連同葉子一起向後擺動）
  float sway = sin(frameCount * 0.18 + phase) * 3.5;
  float stemBaseX = x - 1;
  float stemBaseY = headY - headSize * 0.45;
  float stemTipX = x - 14 + sway * 0.6;
  float stemTipY = headY - headSize * 1.15 + sway;

  stroke(#3FD968);
  strokeWeight(2.2);
  noFill();
  bezier(stemBaseX, stemBaseY,
         x - 3, stemBaseY - 10,
         x - 9, stemTipY - 3,
         stemTipX, stemTipY);
  noStroke();

  // 2. 葉片或花朵（細長、有弧度、兩端尖尖的葉子，向後飄動）
  pushMatrix();
  translate(stemTipX, stemTipY);
  rotate(-0.28 + sin(frameCount * 0.18 + phase) * 0.16);
  if (hasFlower) {
    fill(#FFC2D9);
    ellipse(-3, 0, 7, 7);
    ellipse(3, 0, 7, 7);
    ellipse(0, -3, 7, 7);
    ellipse(0, 3, 7, 7);
    fill(#FFF066);
    ellipse(0, 0, 4.5, 4.5);
  } else {
    // 細長、有弧度、兩端尖尖的葉片
    fill(#52E86E);
    beginShape();
    vertex(0, 0);
    bezierVertex(-6, -6, -15, -4, -21, 2);
    bezierVertex(-14, 5, -6, 4, 0, 0);
    endShape(CLOSE);
    // 葉脈微光
    stroke(#8CFF9E);
    strokeWeight(1);
    line(-2, 0, -16, 1);
    noStroke();
  }
  popMatrix();

  // 3. 黃皮克敏的大耳朵（後側耳朵）
  if (type == 1) {
    fill(lerpColor(c, color(0), 0.15));
    triangle(x - 3, headY - 2, x - 12, headY - 13, x - 9, headY + 3);
  }

  // 4. 身體（頭比較大、身體比較小，紫皮克敏較胖）
  fill(c);
  ellipse(x, bodyY, bodyW, bodyH);
  // 身體立體感高光
  fill(255, 255, 255, 45);
  ellipse(x + bodyW * 0.15, bodyY - bodyH * 0.1, bodyW * 0.45, bodyH * 0.55);

  // 5. 頭部（較大、圓潤）
  fill(c);
  ellipse(x + 1, headY, headSize, headSize * 0.94);
  // 頭部立體感高光
  fill(255, 255, 255, 55);
  ellipse(x + 3, headY - headSize * 0.22, headSize * 0.45, headSize * 0.3);

  // 6. 紅皮克敏的尖鼻子
  if (type == 0) {
    fill(c);
    triangle(x + headSize * 0.42, headY - 1,
             x + headSize * 0.82, headY + 2,
             x + headSize * 0.42, headY + 4.5);
  }

  // 7. 黃皮克敏的大耳朵（前側耳朵）
  if (type == 1) {
    fill(c);
    triangle(x - 1, headY, x - 10, headY - 11, x - 7, headY + 5);
    fill(255, 190, 120, 160);
    triangle(x - 2, headY, x - 8, headY - 8, x - 6, headY + 3);
  }

  // 8. 眼睛（朝向右方，帶有白色眼球與黑色瞳孔）
  float eyeX = x + headSize * 0.26;
  float eyeY = headY - headSize * 0.08;
  fill(255);
  ellipse(eyeX, eyeY, 5.2, 5.8);
  fill(20);
  ellipse(eyeX + 1.1, eyeY, 2.6, 3.0);
}

// 6. 近景不規則岩壁剪影 + 大發光水晶 + 洞窟植物
void drawForegroundCave() {
  float scroll = frameCount * 1.8;

  int spacing = 185;
  float offset = scroll % spacing;
  int baseIndex = floor(scroll / spacing);

  for (int i = -1; i < 5; i++) {
    int idx = baseIndex + i;
    float baseX = i * spacing - offset + 40;
    float n = noise((baseX + scroll) * 0.02 + 100);
    float spike = (n > 0.62) ? (n - 0.62) * 180 : 0;
    float rockY = 338 + n * 28 - spike;

    if (idx % 2 == 0) {
      drawGlowingCrystalCluster(baseX, rockY + 25);
    } else {
      drawCaveFoliage(baseX, rockY + 22);
    }
  }

  // 前景深藍色尖銳岩壁剪影
  fill(#0A335C);
  beginShape();
  vertex(0, height);
  for (int x = 0; x <= width; x += 10) {
    float n = noise((x + scroll) * 0.02 + 100);
    float spike = (n > 0.62) ? (n - 0.62) * 180 : 0;
    float y = 338 + n * 28 - spike;
    vertex(x, y);
  }
  vertex(width, height);
  endShape(CLOSE);
}

// 多面體發光水晶簇
void drawGlowingCrystalCluster(float x, float y) {
  float pulse = 1.0 + sin(frameCount * 0.06 + x * 0.05) * 0.1;
  fill(70, 235, 255, 32);
  ellipse(x, y - 32, 85 * pulse, 85 * pulse);
  fill(140, 250, 255, 55);
  ellipse(x, y - 30, 48 * pulse, 48 * pulse);

  fill(#25A8D9);
  beginShape();
  vertex(x - 16, y + 15);
  vertex(x - 22, y - 32);
  vertex(x - 12, y - 44);
  vertex(x - 4, y - 28);
  vertex(x - 4, y + 15);
  endShape(CLOSE);

  fill(#5AF2FF);
  beginShape();
  vertex(x - 8, y + 15);
  vertex(x - 11, y - 40);
  vertex(x, y - 58);
  vertex(x + 11, y - 38);
  vertex(x + 8, y + 15);
  endShape(CLOSE);

  fill(#BFFFFF);
  beginShape();
  vertex(x - 2, y + 15);
  vertex(x - 5, y - 39);
  vertex(x, y - 58);
  vertex(x + 3, y - 36);
  endShape(CLOSE);

  fill(#1F92C7);
  beginShape();
  vertex(x + 6, y + 15);
  vertex(x + 12, y - 30);
  vertex(x + 22, y - 36);
  vertex(x + 18, y + 15);
  endShape(CLOSE);
}

// 洞窟剪影植物（蕨類與捲曲藤蔓）
void drawCaveFoliage(float x, float y) {
  fill(#0B3A57);
  for (int a = -3; a <= 3; a++) {
    pushMatrix();
    translate(x, y);
    rotate(a * 0.36);
    beginShape();
    vertex(0, 15);
    vertex(-4, -26);
    vertex(0, -48 + abs(a) * 4);
    vertex(4, -26);
    endShape(CLOSE);
    popMatrix();
  }

  stroke(#0B3A57);
  strokeWeight(3);
  noFill();
  beginShape();
  vertex(x - 20, y + 15);
  bezierVertex(x - 26, y - 25, x - 35, y - 42, x - 22, y - 45);
  bezierVertex(x - 12, y - 47, x - 14, y - 35, x - 21, y - 36);
  endShape();
  noStroke();
}
