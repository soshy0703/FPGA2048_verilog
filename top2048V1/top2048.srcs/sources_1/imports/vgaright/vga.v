`timescale 1ns / 1ps

// VGA 640x480 @ 60Hz 控制模块（已修复 y 坐标计数 Bug）
// 标准时序参数：
//   行: 800 像素 (96同步 + 48后廊 + 640显示 + 16前廊)
//   场: 525 行  (2同步  + 33后廊 + 480显示 + 10前廊)
module vga(rst, dclk, db, r, g, b, hs, vs, x, y);
    input dclk, rst;
    input [2:0] db;
    output r, g, b;
    output reg hs, vs;
    output reg [9:0] x, y;

    reg [10:0] count_h, count_v;
    reg flag;

    assign {r, g, b} = (flag == 1) ? db : 3'b000;

    always @(posedge dclk) begin
        if (rst) begin
            count_h <= 0;
            count_v <= 0;
            hs      <= 1;
            vs      <= 1;
            x       <= 0;
            y       <= 0;
            flag    <= 0;
        end else begin
            // ---------- 行计数 ----------
            if (count_h == 799)
                count_h <= 0;
            else
                count_h <= count_h + 1;

            // ---------- 场计数（在每行末尾递增）----------
            if (count_h == 799) begin
                if (count_v == 524)
                    count_v <= 0;
                else
                    count_v <= count_v + 1;
            end

            // ---------- 水平同步（低有效，前96个时钟为脉冲）----------
            if (count_h < 96)
                hs <= 0;
            else
                hs <= 1;

            // ---------- 垂直同步（低有效，前2行为脉冲）----------
            if (count_v < 2)
                vs <= 0;
            else
                vs <= 1;

            // ---------- 有效显示区域 ----------
            // 水平有效：count_h in [144, 783]  (96+48=144, 144+640-1=783)
            // 垂直有效：count_v in [35,  514]  (2+33=35,   35+480-1=514)
            if (count_v >= 35 && count_v <= 514 &&
                count_h >= 144 && count_h <= 783) begin
                flag <= 1;
                x    <= count_h - 144;
                y    <= count_v - 35;
            end else begin
                flag <= 0;
                x    <= 0;
                // 垂直消隐期间将 y 清零，避免残留
                if (count_v < 35 || count_v > 514)
                    y <= 0;
            end
        end
    end
endmodule
