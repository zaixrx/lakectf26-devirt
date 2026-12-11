; Function Attrs: alwaysinline mustprogress sspstrong uwtable
define dso_local void @__vm_stub.26(ptr noalias noundef %memory) local_unnamed_addr #4 {
entry:
  %0 = getelementptr i8, ptr %memory, i64 99648
  %1 = getelementptr i8, ptr %memory, i64 99652
  %2 = getelementptr i8, ptr %memory, i64 99656
  %3 = getelementptr i8, ptr %memory, i64 99660
  %4 = getelementptr i8, ptr %memory, i64 99664
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 32160
  %6 = load i64, ptr %5, align 1, !alias.scope !2529
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 %6
  %8 = load i16, ptr %7, align 1, !alias.scope !2532
  %9 = zext i16 %8 to i32
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 49820
  store i32 %9, ptr %10, align 1, !alias.scope !2535
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 49816
  store i32 4, ptr %11, align 1, !alias.scope !2538
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 49816
  %13 = load i32, ptr %12, align 1, !alias.scope !2541
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 49820
  %15 = load i32, ptr %14, align 1, !alias.scope !2544
  %16 = zext i32 %15 to i64
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 32096
  %18 = load i64, ptr %17, align 1, !alias.scope !2547
  %19 = add i64 %18, -6368
  %20 = tail call i64 @llvm.fshl.i64(i64 %19, i64 %19, i64 60)
  switch i64 %20, label %56 [
    i64 0, label %21
    i64 1, label %23
    i64 2, label %25
    i64 3, label %27
    i64 4, label %29
    i64 5, label %31
    i64 6, label %34
    i64 7, label %45
  ]

21:                                               ; preds = %entry
  %22 = add i32 %15, %13
  br label %Handler_0x1a30.exit.i

23:                                               ; preds = %entry
  %24 = sub i32 %15, %13
  br label %Handler_0x1a30.exit.i

25:                                               ; preds = %entry
  %26 = and i32 %15, %13
  br label %Handler_0x1a30.exit.i

27:                                               ; preds = %entry
  %28 = or i32 %15, %13
  br label %Handler_0x1a30.exit.i

29:                                               ; preds = %entry
  %30 = xor i32 %15, %13
  br label %Handler_0x1a30.exit.i

31:                                               ; preds = %entry
  %32 = and i32 %15, 65535
  %33 = xor i32 %32, 65535
  br label %Handler_0x1a30.exit.i

34:                                               ; preds = %entry
  %35 = and i32 %13, 15
  %36 = trunc nuw nsw i32 %35 to i8
  switch i8 %36, label %37 [
    i8 0, label %Handler_0x1a30.exit.i
    i8 1, label %42
  ]

37:                                               ; preds = %34
  %38 = add nsw i32 %35, -1
  %39 = zext nneg i32 %38 to i64
  %40 = shl nuw nsw i64 %16, %39
  %41 = trunc i64 %40 to i32
  br label %42

42:                                               ; preds = %37, %34
  %43 = phi i32 [ %41, %37 ], [ %15, %34 ]
  %44 = shl i32 %43, 1
  br label %Handler_0x1a30.exit.i

45:                                               ; preds = %entry
  %46 = and i32 %13, 15
  %47 = trunc nuw nsw i32 %46 to i8
  switch i8 %47, label %50 [
    i8 0, label %Handler_0x1a30.exit.i
    i8 1, label %48
  ]

48:                                               ; preds = %45
  %49 = lshr i32 %15, 1
  br label %Handler_0x1a30.exit.i

50:                                               ; preds = %45
  %51 = add nsw i32 %46, -1
  %52 = zext nneg i32 %51 to i64
  %53 = lshr i64 %16, %52
  %54 = lshr i64 %53, 1
  %55 = trunc nuw nsw i64 %54 to i32
  br label %Handler_0x1a30.exit.i

56:                                               ; preds = %entry
  unreachable

Handler_0x1a30.exit.i:                            ; preds = %50, %48, %45, %42, %34, %31, %29, %27, %25, %23, %21
  %57 = phi i32 [ %49, %48 ], [ %22, %21 ], [ %24, %23 ], [ %26, %25 ], [ %28, %27 ], [ %30, %29 ], [ %33, %31 ], [ %15, %34 ], [ %44, %42 ], [ %15, %45 ], [ %55, %50 ]
  store i32 %57, ptr %14, align 1, !alias.scope !2550
  %58 = getelementptr inbounds nuw i8, ptr %4, i64 49820
  %59 = load i32, ptr %58, align 1, !alias.scope !2553
  %60 = and i32 %59, 255
  store i32 %60, ptr %58, align 1, !alias.scope !2556
  %61 = getelementptr inbounds nuw i8, ptr %4, i64 49820
  %62 = load i32, ptr %61, align 1, !alias.scope !2559
  %63 = getelementptr inbounds nuw i8, ptr %4, i64 32856
  %64 = load i32, ptr %63, align 1, !alias.scope !2562
  %65 = icmp ugt i32 %62, %64
  br i1 %65, label %inst_0x1dba.i.i, label %__block_stub_0.25.exit

inst_0x1dba.i.i:                                  ; preds = %Handler_0x1a30.exit.i
  tail call void @exit(i32 1) #15
  unreachable

__block_stub_0.25.exit:                           ; preds = %Handler_0x1a30.exit.i
  %66 = getelementptr inbounds nuw i8, ptr %4, i64 32160
  %67 = load i64, ptr %66, align 1, !alias.scope !2565
  %68 = getelementptr inbounds nuw i8, ptr %4, i64 49820
  %69 = load i32, ptr %68, align 1, !alias.scope !2568
  %70 = trunc i32 %69 to i16
  %71 = getelementptr inbounds nuw i8, ptr %4, i64 %67
  store i16 %70, ptr %71, align 1, !alias.scope !2571
  %72 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %73 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %74 = load i32, ptr %73, align 1, !alias.scope !2574
  %75 = and i32 %74, 255
  %76 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %77 = load i32, ptr %76, align 1, !alias.scope !2577
  %78 = trunc i32 %77 to i16
  %79 = getelementptr inbounds nuw i8, ptr %4, i64 51932
  store i16 %78, ptr %79, align 1, !alias.scope !2580
  store i16 8, ptr %0, align 2, !alias.scope !2583
  store i16 14, ptr %1, align 2, !alias.scope !2583
  store i16 13, ptr %2, align 2, !alias.scope !2583
  store i16 4, ptr %3, align 2, !alias.scope !2583
  store i16 4, ptr %4, align 2, !alias.scope !2583
  %80 = load i16, ptr %7, align 1, !alias.scope !2586
  %81 = zext i16 %80 to i32
  store i32 %81, ptr %10, align 1, !alias.scope !2589
  store i32 4, ptr %11, align 1, !alias.scope !2592
  %82 = zext i32 %57 to i64
  switch i64 %20, label %118 [
    i64 0, label %83
    i64 1, label %85
    i64 2, label %87
    i64 3, label %89
    i64 4, label %91
    i64 5, label %93
    i64 6, label %96
    i64 7, label %107
  ]

83:                                               ; preds = %__block_stub_0.25.exit
  %84 = add i32 %57, %13
  br label %Handler_0x1d90.exit.i

85:                                               ; preds = %__block_stub_0.25.exit
  %86 = sub i32 %57, %13
  br label %Handler_0x1d90.exit.i

87:                                               ; preds = %__block_stub_0.25.exit
  %88 = and i32 %57, %13
  br label %Handler_0x1d90.exit.i

89:                                               ; preds = %__block_stub_0.25.exit
  %90 = or i32 %57, %13
  br label %Handler_0x1d90.exit.i

91:                                               ; preds = %__block_stub_0.25.exit
  %92 = xor i32 %57, %13
  br label %Handler_0x1d90.exit.i

93:                                               ; preds = %__block_stub_0.25.exit
  %94 = and i32 %57, 65535
  %95 = xor i32 %94, 65535
  br label %Handler_0x1d90.exit.i

96:                                               ; preds = %__block_stub_0.25.exit
  %97 = and i32 %13, 15
  %98 = trunc nuw nsw i32 %97 to i8
  switch i8 %98, label %99 [
    i8 0, label %Handler_0x1d90.exit.i
    i8 1, label %104
  ]

99:                                               ; preds = %96
  %100 = add nsw i32 %97, -1
  %101 = zext nneg i32 %100 to i64
  %102 = shl nuw nsw i64 %82, %101
  %103 = trunc i64 %102 to i32
  br label %104

104:                                              ; preds = %99, %96
  %105 = phi i32 [ %103, %99 ], [ %57, %96 ]
  %106 = shl i32 %105, 1
  br label %Handler_0x1d90.exit.i

107:                                              ; preds = %__block_stub_0.25.exit
  %108 = and i32 %13, 15
  %109 = trunc nuw nsw i32 %108 to i8
  switch i8 %109, label %112 [
    i8 0, label %Handler_0x1d90.exit.i
    i8 1, label %110
  ]

110:                                              ; preds = %107
  %111 = lshr i32 %57, 1
  br label %Handler_0x1d90.exit.i

112:                                              ; preds = %107
  %113 = add nsw i32 %108, -1
  %114 = zext nneg i32 %113 to i64
  %115 = lshr i64 %82, %114
  %116 = lshr i64 %115, 1
  %117 = trunc nuw nsw i64 %116 to i32
  br label %Handler_0x1d90.exit.i

118:                                              ; preds = %__block_stub_0.25.exit
  unreachable

Handler_0x1d90.exit.i:                            ; preds = %83, %85, %87, %89, %91, %93, %96, %104, %107, %110, %112
  %119 = phi i32 [ %111, %110 ], [ %84, %83 ], [ %86, %85 ], [ %88, %87 ], [ %90, %89 ], [ %92, %91 ], [ %95, %93 ], [ %57, %96 ], [ %106, %104 ], [ %57, %107 ], [ %117, %112 ]
  store i32 %119, ptr %14, align 1, !alias.scope !2595
  store i32 %60, ptr %58, align 1, !alias.scope !2598
  %120 = load i64, ptr %66, align 1, !alias.scope !2601
  %121 = load i32, ptr %68, align 1, !alias.scope !2604
  %122 = trunc i32 %121 to i16
  %123 = getelementptr inbounds nuw i8, ptr %4, i64 %120
  store i16 %122, ptr %123, align 1, !alias.scope !2607
  store i32 0, ptr %72, align 1, !alias.scope !2610
  %124 = getelementptr inbounds nuw i8, ptr %4, i64 51932
  %125 = load i16, ptr %124, align 1, !alias.scope !2613
  %126 = zext i16 %125 to i32
  %127 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  store i32 %126, ptr %127, align 1, !alias.scope !2616
  %128 = getelementptr inbounds nuw i8, ptr %4, i64 49796
  store i32 13, ptr %128, align 1, !alias.scope !2619
  %129 = getelementptr inbounds nuw i8, ptr %4, i64 49796
  %130 = load i32, ptr %129, align 1, !alias.scope !2622
  %131 = and i32 %130, 255
  store i32 %131, ptr %129, align 1, !alias.scope !2625
  %132 = getelementptr inbounds nuw i8, ptr %4, i64 49796
  %133 = load i32, ptr %132, align 1, !alias.scope !2628
  %134 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %135 = load i32, ptr %134, align 1, !alias.scope !2631
  %136 = zext i32 %135 to i64
  switch i64 %20, label %172 [
    i64 0, label %137
    i64 1, label %139
    i64 2, label %141
    i64 3, label %143
    i64 4, label %145
    i64 5, label %147
    i64 6, label %150
    i64 7, label %161
  ]

137:                                              ; preds = %Handler_0x1d90.exit.i
  %138 = add i32 %135, %133
  br label %Handler_0x1a30.exit1.i

139:                                              ; preds = %Handler_0x1d90.exit.i
  %140 = sub i32 %135, %133
  br label %Handler_0x1a30.exit1.i

141:                                              ; preds = %Handler_0x1d90.exit.i
  %142 = and i32 %135, %133
  br label %Handler_0x1a30.exit1.i

143:                                              ; preds = %Handler_0x1d90.exit.i
  %144 = or i32 %135, %133
  br label %Handler_0x1a30.exit1.i

145:                                              ; preds = %Handler_0x1d90.exit.i
  %146 = xor i32 %135, %133
  br label %Handler_0x1a30.exit1.i

147:                                              ; preds = %Handler_0x1d90.exit.i
  %148 = and i32 %135, 65535
  %149 = xor i32 %148, 65535
  br label %Handler_0x1a30.exit1.i

150:                                              ; preds = %Handler_0x1d90.exit.i
  %151 = and i32 %133, 15
  %152 = trunc nuw nsw i32 %151 to i8
  switch i8 %152, label %153 [
    i8 0, label %Handler_0x1a30.exit1.i
    i8 1, label %158
  ]

153:                                              ; preds = %150
  %154 = add nsw i32 %151, -1
  %155 = zext nneg i32 %154 to i64
  %156 = shl nuw nsw i64 %136, %155
  %157 = trunc i64 %156 to i32
  br label %158

158:                                              ; preds = %153, %150
  %159 = phi i32 [ %157, %153 ], [ %135, %150 ]
  %160 = shl i32 %159, 1
  br label %Handler_0x1a30.exit1.i

161:                                              ; preds = %Handler_0x1d90.exit.i
  %162 = and i32 %133, 15
  %163 = trunc nuw nsw i32 %162 to i8
  switch i8 %163, label %166 [
    i8 0, label %Handler_0x1a30.exit1.i
    i8 1, label %164
  ]

164:                                              ; preds = %161
  %165 = lshr i32 %135, 1
  br label %Handler_0x1a30.exit1.i

166:                                              ; preds = %161
  %167 = add nsw i32 %162, -1
  %168 = zext nneg i32 %167 to i64
  %169 = lshr i64 %136, %168
  %170 = lshr i64 %169, 1
  %171 = trunc nuw nsw i64 %170 to i32
  br label %Handler_0x1a30.exit1.i

172:                                              ; preds = %Handler_0x1d90.exit.i
  unreachable

Handler_0x1a30.exit1.i:                           ; preds = %166, %164, %161, %158, %150, %147, %145, %143, %141, %139, %137
  %173 = phi i32 [ %165, %164 ], [ %138, %137 ], [ %140, %139 ], [ %142, %141 ], [ %144, %143 ], [ %146, %145 ], [ %149, %147 ], [ %135, %150 ], [ %160, %158 ], [ %135, %161 ], [ %171, %166 ]
  store i32 %173, ptr %134, align 1, !alias.scope !2634
  store i32 %75, ptr %73, align 1, !alias.scope !2637
  %174 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %175 = load i32, ptr %174, align 1, !alias.scope !2640
  %176 = zext i32 %175 to i64
  %177 = add nuw nsw i64 %176, 2
  %178 = getelementptr inbounds nuw i8, ptr %4, i64 32860
  %179 = load i32, ptr %178, align 1, !alias.scope !2643
  %180 = zext i32 %179 to i64
  %181 = icmp samesign ugt i64 %177, %180
  br i1 %181, label %inst_0x1dba.i2.i, label %Handler_0x1d90.exit3.i

inst_0x1dba.i2.i:                                 ; preds = %Handler_0x1a30.exit1.i
  tail call void @exit(i32 1) #15, !noalias !2646
  unreachable

Handler_0x1d90.exit3.i:                           ; preds = %Handler_0x1a30.exit1.i
  %182 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %183 = load i32, ptr %182, align 1, !alias.scope !2649
  %184 = zext i32 %183 to i64
  %185 = getelementptr inbounds nuw i8, ptr %4, i64 32184
  %186 = load i64, ptr %185, align 1, !alias.scope !2652
  %187 = getelementptr i8, ptr %4, i64 %186
  %188 = getelementptr i8, ptr %187, i64 %184
  %189 = load i8, ptr %188, align 1, !alias.scope !2655
  %190 = zext i8 %189 to i32
  %191 = getelementptr inbounds nuw i8, ptr %4, i64 49800
  store i32 %190, ptr %191, align 1, !alias.scope !2658
  %192 = getelementptr inbounds nuw i8, ptr %4, i64 49812
  %193 = getelementptr inbounds nuw i8, ptr %4, i64 49812
  %194 = load i32, ptr %193, align 1, !alias.scope !2661
  %195 = zext i32 %173 to i64
  switch i64 %20, label %231 [
    i64 0, label %196
    i64 1, label %198
    i64 2, label %200
    i64 3, label %202
    i64 4, label %204
    i64 5, label %206
    i64 6, label %209
    i64 7, label %220
  ]

196:                                              ; preds = %Handler_0x1d90.exit3.i
  %197 = add i32 %194, %173
  br label %Handler_0x1a30.exit4.i

198:                                              ; preds = %Handler_0x1d90.exit3.i
  %199 = sub i32 %173, %194
  br label %Handler_0x1a30.exit4.i

200:                                              ; preds = %Handler_0x1d90.exit3.i
  %201 = and i32 %194, %173
  br label %Handler_0x1a30.exit4.i

202:                                              ; preds = %Handler_0x1d90.exit3.i
  %203 = or i32 %194, %173
  br label %Handler_0x1a30.exit4.i

204:                                              ; preds = %Handler_0x1d90.exit3.i
  %205 = xor i32 %194, %173
  br label %Handler_0x1a30.exit4.i

206:                                              ; preds = %Handler_0x1d90.exit3.i
  %207 = and i32 %173, 65535
  %208 = xor i32 %207, 65535
  br label %Handler_0x1a30.exit4.i

209:                                              ; preds = %Handler_0x1d90.exit3.i
  %210 = and i32 %194, 15
  %211 = trunc nuw nsw i32 %210 to i8
  switch i8 %211, label %212 [
    i8 0, label %Handler_0x1a30.exit4.i
    i8 1, label %217
  ]

212:                                              ; preds = %209
  %213 = add nsw i32 %210, -1
  %214 = zext nneg i32 %213 to i64
  %215 = shl nuw nsw i64 %195, %214
  %216 = trunc i64 %215 to i32
  br label %217

217:                                              ; preds = %212, %209
  %218 = phi i32 [ %216, %212 ], [ %173, %209 ]
  %219 = shl i32 %218, 1
  br label %Handler_0x1a30.exit4.i

220:                                              ; preds = %Handler_0x1d90.exit3.i
  %221 = and i32 %194, 15
  %222 = trunc nuw nsw i32 %221 to i8
  switch i8 %222, label %225 [
    i8 0, label %Handler_0x1a30.exit4.i
    i8 1, label %223
  ]

223:                                              ; preds = %220
  %224 = lshr i32 %173, 1
  br label %Handler_0x1a30.exit4.i

225:                                              ; preds = %220
  %226 = add nsw i32 %221, -1
  %227 = zext nneg i32 %226 to i64
  %228 = lshr i64 %195, %227
  %229 = lshr i64 %228, 1
  %230 = trunc nuw nsw i64 %229 to i32
  br label %Handler_0x1a30.exit4.i

231:                                              ; preds = %Handler_0x1d90.exit3.i
  unreachable

Handler_0x1a30.exit4.i:                           ; preds = %225, %223, %220, %217, %209, %206, %204, %202, %200, %198, %196
  %232 = phi i32 [ %224, %223 ], [ %197, %196 ], [ %199, %198 ], [ %201, %200 ], [ %203, %202 ], [ %205, %204 ], [ %208, %206 ], [ %173, %209 ], [ %219, %217 ], [ %173, %220 ], [ %230, %225 ]
  %233 = getelementptr inbounds nuw i8, ptr %4, i64 49808
  %234 = getelementptr inbounds nuw i8, ptr %4, i64 49808
  %235 = load i32, ptr %234, align 1, !alias.scope !2664
  %236 = zext i32 %235 to i64
  %237 = getelementptr i8, ptr %187, i64 %236
  %238 = load i8, ptr %237, align 1, !alias.scope !2667
  %239 = zext i8 %238 to i32
  store i32 %239, ptr %234, align 1, !alias.scope !2670
  store i32 8, ptr %192, align 1, !alias.scope !2673
  %240 = zext i32 %232 to i64
  %241 = getelementptr inbounds nuw i8, ptr %4, i64 32144
  %242 = load i64, ptr %241, align 1, !alias.scope !2676
  %243 = add i64 %242, -6368
  %244 = tail call i64 @llvm.fshl.i64(i64 %243, i64 %243, i64 60)
  switch i64 %244, label %280 [
    i64 0, label %245
    i64 1, label %247
    i64 2, label %249
    i64 3, label %251
    i64 4, label %253
    i64 5, label %255
    i64 6, label %258
    i64 7, label %269
  ]

245:                                              ; preds = %Handler_0x1a30.exit4.i
  %246 = add i32 %232, %194
  br label %Handler_0x1a30.exit5.i

247:                                              ; preds = %Handler_0x1a30.exit4.i
  %248 = sub i32 %232, %194
  br label %Handler_0x1a30.exit5.i

249:                                              ; preds = %Handler_0x1a30.exit4.i
  %250 = and i32 %232, %194
  br label %Handler_0x1a30.exit5.i

251:                                              ; preds = %Handler_0x1a30.exit4.i
  %252 = or i32 %232, %194
  br label %Handler_0x1a30.exit5.i

253:                                              ; preds = %Handler_0x1a30.exit4.i
  %254 = xor i32 %232, %194
  br label %Handler_0x1a30.exit5.i

255:                                              ; preds = %Handler_0x1a30.exit4.i
  %256 = and i32 %232, 65535
  %257 = xor i32 %256, 65535
  br label %Handler_0x1a30.exit5.i

258:                                              ; preds = %Handler_0x1a30.exit4.i
  %259 = and i32 %194, 15
  %260 = trunc nuw nsw i32 %259 to i8
  switch i8 %260, label %261 [
    i8 0, label %Handler_0x1a30.exit5.i
    i8 1, label %266
  ]

261:                                              ; preds = %258
  %262 = add nsw i32 %259, -1
  %263 = zext nneg i32 %262 to i64
  %264 = shl nuw nsw i64 %240, %263
  %265 = trunc i64 %264 to i32
  br label %266

266:                                              ; preds = %261, %258
  %267 = phi i32 [ %265, %261 ], [ %232, %258 ]
  %268 = shl i32 %267, 1
  br label %Handler_0x1a30.exit5.i

269:                                              ; preds = %Handler_0x1a30.exit4.i
  %270 = and i32 %194, 15
  %271 = trunc nuw nsw i32 %270 to i8
  switch i8 %271, label %274 [
    i8 0, label %Handler_0x1a30.exit5.i
    i8 1, label %272
  ]

272:                                              ; preds = %269
  %273 = lshr i32 %232, 1
  br label %Handler_0x1a30.exit5.i

274:                                              ; preds = %269
  %275 = add nsw i32 %270, -1
  %276 = zext nneg i32 %275 to i64
  %277 = lshr i64 %240, %276
  %278 = lshr i64 %277, 1
  %279 = trunc nuw nsw i64 %278 to i32
  br label %Handler_0x1a30.exit5.i

280:                                              ; preds = %Handler_0x1a30.exit4.i
  unreachable

Handler_0x1a30.exit5.i:                           ; preds = %274, %272, %269, %266, %258, %255, %253, %251, %249, %247, %245
  %281 = phi i32 [ %273, %272 ], [ %246, %245 ], [ %248, %247 ], [ %250, %249 ], [ %252, %251 ], [ %254, %253 ], [ %257, %255 ], [ %232, %258 ], [ %268, %266 ], [ %232, %269 ], [ %279, %274 ]
  store i32 %281, ptr %233, align 1, !alias.scope !2679
  %282 = getelementptr inbounds nuw i8, ptr %4, i64 49800
  %283 = load i32, ptr %282, align 1, !alias.scope !2682
  %284 = zext i32 %283 to i64
  %285 = getelementptr inbounds nuw i8, ptr %4, i64 32120
  %286 = load i64, ptr %285, align 1, !alias.scope !2685
  %287 = add i64 %286, -6368
  %288 = tail call i64 @llvm.fshl.i64(i64 %287, i64 %287, i64 60)
  switch i64 %288, label %324 [
    i64 0, label %289
    i64 1, label %291
    i64 2, label %293
    i64 3, label %295
    i64 4, label %297
    i64 5, label %299
    i64 6, label %302
    i64 7, label %313
  ]

289:                                              ; preds = %Handler_0x1a30.exit5.i
  %290 = add i32 %283, %281
  br label %__block_stub_0.2.exit

291:                                              ; preds = %Handler_0x1a30.exit5.i
  %292 = sub i32 %283, %281
  br label %__block_stub_0.2.exit

293:                                              ; preds = %Handler_0x1a30.exit5.i
  %294 = and i32 %283, %281
  br label %__block_stub_0.2.exit

295:                                              ; preds = %Handler_0x1a30.exit5.i
  %296 = or i32 %283, %281
  br label %__block_stub_0.2.exit

297:                                              ; preds = %Handler_0x1a30.exit5.i
  %298 = xor i32 %283, %281
  br label %__block_stub_0.2.exit

299:                                              ; preds = %Handler_0x1a30.exit5.i
  %300 = and i32 %283, 65535
  %301 = xor i32 %300, 65535
  br label %__block_stub_0.2.exit

302:                                              ; preds = %Handler_0x1a30.exit5.i
  %303 = and i32 %281, 15
  %304 = trunc nuw nsw i32 %303 to i8
  switch i8 %304, label %305 [
    i8 0, label %__block_stub_0.2.exit
    i8 1, label %310
  ]

305:                                              ; preds = %302
  %306 = add nsw i32 %303, -1
  %307 = zext nneg i32 %306 to i64
  %308 = shl nuw nsw i64 %284, %307
  %309 = trunc i64 %308 to i32
  br label %310

310:                                              ; preds = %305, %302
  %311 = phi i32 [ %309, %305 ], [ %283, %302 ]
  %312 = shl i32 %311, 1
  br label %__block_stub_0.2.exit

313:                                              ; preds = %Handler_0x1a30.exit5.i
  %314 = and i32 %281, 15
  %315 = trunc nuw nsw i32 %314 to i8
  switch i8 %315, label %318 [
    i8 0, label %__block_stub_0.2.exit
    i8 1, label %316
  ]

316:                                              ; preds = %313
  %317 = lshr i32 %283, 1
  br label %__block_stub_0.2.exit

318:                                              ; preds = %313
  %319 = add nsw i32 %314, -1
  %320 = zext nneg i32 %319 to i64
  %321 = lshr i64 %284, %320
  %322 = lshr i64 %321, 1
  %323 = trunc nuw nsw i64 %322 to i32
  br label %__block_stub_0.2.exit

324:                                              ; preds = %Handler_0x1a30.exit5.i
  unreachable

__block_stub_0.2.exit:                            ; preds = %289, %291, %293, %295, %297, %299, %302, %310, %313, %316, %318
  %325 = phi i32 [ %317, %316 ], [ %290, %289 ], [ %292, %291 ], [ %294, %293 ], [ %296, %295 ], [ %298, %297 ], [ %301, %299 ], [ %283, %302 ], [ %312, %310 ], [ %283, %313 ], [ %323, %318 ]
  store i32 %325, ptr %282, align 1, !alias.scope !2688
  %326 = getelementptr inbounds nuw i8, ptr %4, i64 49800
  %327 = load i32, ptr %326, align 1, !alias.scope !2691
  %328 = and i32 %327, 255
  %329 = getelementptr inbounds nuw i8, ptr %4, i64 49800
  %330 = load i16, ptr %329, align 1, !alias.scope !2694
  %331 = icmp eq i16 %330, 0
  %332 = zext i1 %331 to i8
  %333 = getelementptr inbounds nuw i8, ptr %4, i64 51938
  store i8 %332, ptr %333, align 1, !alias.scope !2697
  %334 = load i32, ptr %329, align 1, !alias.scope !2700
  %335 = lshr i32 %334, 15
  %336 = trunc i32 %335 to i8
  %337 = and i8 %336, 1
  %338 = getelementptr inbounds nuw i8, ptr %4, i64 51936
  store i8 %337, ptr %338, align 1, !alias.scope !2703
  store i32 %328, ptr %326, align 1, !alias.scope !2706
  %339 = getelementptr inbounds nuw i8, ptr %4, i64 49800
  %340 = load i32, ptr %339, align 1, !alias.scope !2709
  %341 = trunc i32 %340 to i16
  %342 = getelementptr inbounds nuw i8, ptr %4, i64 51920
  store i16 %341, ptr %342, align 1, !alias.scope !2712
  %343 = load i16, ptr %7, align 1, !alias.scope !2715
  %344 = zext i16 %343 to i32
  store i32 %344, ptr %10, align 1, !alias.scope !2718
  %345 = zext i32 %119 to i64
  switch i64 %20, label %381 [
    i64 0, label %346
    i64 1, label %348
    i64 2, label %350
    i64 3, label %352
    i64 4, label %354
    i64 5, label %356
    i64 6, label %359
    i64 7, label %370
  ]

346:                                              ; preds = %__block_stub_0.2.exit
  %347 = add i32 %119, %13
  br label %__block_stub_0.1.exit

348:                                              ; preds = %__block_stub_0.2.exit
  %349 = sub i32 %119, %13
  br label %__block_stub_0.1.exit

350:                                              ; preds = %__block_stub_0.2.exit
  %351 = and i32 %119, %13
  br label %__block_stub_0.1.exit

352:                                              ; preds = %__block_stub_0.2.exit
  %353 = or i32 %119, %13
  br label %__block_stub_0.1.exit

354:                                              ; preds = %__block_stub_0.2.exit
  %355 = xor i32 %119, %13
  br label %__block_stub_0.1.exit

356:                                              ; preds = %__block_stub_0.2.exit
  %357 = and i32 %119, 65535
  %358 = xor i32 %357, 65535
  br label %__block_stub_0.1.exit

359:                                              ; preds = %__block_stub_0.2.exit
  %360 = and i32 %13, 15
  %361 = trunc nuw nsw i32 %360 to i8
  switch i8 %361, label %362 [
    i8 0, label %__block_stub_0.1.exit
    i8 1, label %367
  ]

362:                                              ; preds = %359
  %363 = add nsw i32 %360, -1
  %364 = zext nneg i32 %363 to i64
  %365 = shl nuw nsw i64 %345, %364
  %366 = trunc i64 %365 to i32
  br label %367

367:                                              ; preds = %362, %359
  %368 = phi i32 [ %366, %362 ], [ %119, %359 ]
  %369 = shl i32 %368, 1
  br label %__block_stub_0.1.exit

370:                                              ; preds = %__block_stub_0.2.exit
  %371 = and i32 %13, 15
  %372 = trunc nuw nsw i32 %371 to i8
  switch i8 %372, label %375 [
    i8 0, label %__block_stub_0.1.exit
    i8 1, label %373
  ]

373:                                              ; preds = %370
  %374 = lshr i32 %119, 1
  br label %__block_stub_0.1.exit

375:                                              ; preds = %370
  %376 = add nsw i32 %371, -1
  %377 = zext nneg i32 %376 to i64
  %378 = lshr i64 %345, %377
  %379 = lshr i64 %378, 1
  %380 = trunc nuw nsw i64 %379 to i32
  br label %__block_stub_0.1.exit

381:                                              ; preds = %__block_stub_0.2.exit
  unreachable

__block_stub_0.1.exit:                            ; preds = %346, %348, %350, %352, %354, %356, %359, %367, %370, %373, %375
  %382 = phi i32 [ %374, %373 ], [ %347, %346 ], [ %349, %348 ], [ %351, %350 ], [ %353, %352 ], [ %355, %354 ], [ %358, %356 ], [ %119, %359 ], [ %369, %367 ], [ %119, %370 ], [ %380, %375 ]
  %383 = load i64, ptr %66, align 1, !alias.scope !2721
  %384 = load i32, ptr %68, align 1, !alias.scope !2724
  %385 = trunc i32 %384 to i16
  %386 = getelementptr inbounds nuw i8, ptr %4, i64 %383
  store i16 %385, ptr %386, align 1, !alias.scope !2727
  store i32 0, ptr %72, align 1, !alias.scope !2730
  store i32 %75, ptr %73, align 1, !alias.scope !2733
  %387 = getelementptr inbounds nuw i8, ptr %4, i64 51918
  store i16 %78, ptr %387, align 1, !alias.scope !2736
  %388 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %389 = getelementptr inbounds nuw i8, ptr %4, i64 32168
  %390 = getelementptr inbounds nuw i8, ptr %4, i64 49804
  %391 = getelementptr inbounds nuw i8, ptr %4, i64 49804
  %392 = getelementptr inbounds nuw i8, ptr %4, i64 32104
  %393 = getelementptr inbounds nuw i8, ptr %4, i64 49804
  %394 = getelementptr inbounds nuw i8, ptr %4, i64 49804
  %395 = getelementptr inbounds nuw i8, ptr %4, i64 32864
  %396 = getelementptr inbounds nuw i8, ptr %4, i64 32192
  %397 = getelementptr inbounds nuw i8, ptr %4, i64 49804
  %398 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %399 = getelementptr inbounds nuw i8, ptr %4, i64 32152
  %400 = getelementptr inbounds nuw i8, ptr %4, i64 49808
  %401 = getelementptr inbounds nuw i8, ptr %4, i64 49812
  %402 = getelementptr inbounds nuw i8, ptr %4, i64 32168
  %403 = getelementptr inbounds nuw i8, ptr %4, i64 49804
  %404 = getelementptr inbounds nuw i8, ptr %4, i64 51928
  %405 = getelementptr inbounds nuw i8, ptr %4, i64 51920
  %406 = getelementptr inbounds nuw i8, ptr %4, i64 51928
  %407 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %408 = getelementptr inbounds nuw i8, ptr %4, i64 51937
  %409 = getelementptr inbounds nuw i8, ptr %4, i64 49796
  %410 = getelementptr inbounds nuw i8, ptr %4, i64 32128
  %411 = getelementptr inbounds nuw i8, ptr %4, i64 49804
  %412 = getelementptr inbounds nuw i8, ptr %4, i64 32192
  %413 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %414 = getelementptr inbounds nuw i8, ptr %4, i64 51918
  %415 = getelementptr inbounds nuw i8, ptr %4, i64 51908
  %416 = getelementptr inbounds nuw i8, ptr %4, i64 51910
  %417 = getelementptr inbounds nuw i8, ptr %4, i64 51910
  %418 = getelementptr inbounds nuw i8, ptr %4, i64 32112
  %419 = getelementptr inbounds nuw i8, ptr %4, i64 51908
  %420 = getelementptr inbounds nuw i8, ptr %4, i64 51906
  %421 = getelementptr inbounds nuw i8, ptr %4, i64 32040
  %422 = getelementptr inbounds nuw i8, ptr %4, i64 51936
  %423 = getelementptr inbounds nuw i8, ptr %4, i64 51937
  %424 = getelementptr inbounds nuw i8, ptr %4, i64 51938
  %425 = getelementptr inbounds nuw i8, ptr %4, i64 49812
  %426 = getelementptr inbounds nuw i8, ptr %4, i64 49812
  %427 = getelementptr inbounds nuw i8, ptr %4, i64 49312
  br label %block_0xc.i

block_0xc.i:                                      ; preds = %__block_stub_0.4.exit, %__block_stub_0.1.exit
  %428 = phi i32 [ %2806, %__block_stub_0.4.exit ], [ %173, %__block_stub_0.1.exit ]
  %429 = phi i32 [ %2534, %__block_stub_0.4.exit ], [ %64, %__block_stub_0.1.exit ]
  %430 = phi i32 [ %2533, %__block_stub_0.4.exit ], [ %62, %__block_stub_0.1.exit ]
  %431 = phi i64 [ %2493, %__block_stub_0.4.exit ], [ %18, %__block_stub_0.1.exit ]
  %432 = phi i32 [ %2920, %__block_stub_0.4.exit ], [ %382, %__block_stub_0.1.exit ]
  %433 = phi i32 [ %2491, %__block_stub_0.4.exit ], [ %13, %__block_stub_0.1.exit ]
  %434 = phi i64 [ %2487, %__block_stub_0.4.exit ], [ %6, %__block_stub_0.1.exit ]
  store i16 7, ptr %0, align 2, !alias.scope !2583
  store i16 14, ptr %1, align 2, !alias.scope !2583
  store i16 66, ptr %2, align 2, !alias.scope !2583
  store i16 3, ptr %3, align 2, !alias.scope !2583
  store i16 12, ptr %4, align 2, !alias.scope !2583
  %435 = getelementptr inbounds nuw i8, ptr %4, i64 %434
  %436 = load i16, ptr %435, align 1, !alias.scope !2739
  %437 = zext i16 %436 to i32
  store i32 %437, ptr %10, align 1, !alias.scope !2742
  store i32 3, ptr %11, align 1, !alias.scope !2745
  %438 = zext i32 %432 to i64
  %439 = add i64 %431, -6368
  %440 = tail call i64 @llvm.fshl.i64(i64 %439, i64 %439, i64 60)
  switch i64 %440, label %476 [
    i64 0, label %441
    i64 1, label %443
    i64 2, label %445
    i64 3, label %447
    i64 4, label %449
    i64 5, label %451
    i64 6, label %454
    i64 7, label %465
  ]

441:                                              ; preds = %block_0xc.i
  %442 = add i32 %433, %432
  br label %Handler_0x1a30.exit.i6

443:                                              ; preds = %block_0xc.i
  %444 = sub i32 %432, %433
  br label %Handler_0x1a30.exit.i6

445:                                              ; preds = %block_0xc.i
  %446 = and i32 %433, %432
  br label %Handler_0x1a30.exit.i6

447:                                              ; preds = %block_0xc.i
  %448 = or i32 %433, %432
  br label %Handler_0x1a30.exit.i6

449:                                              ; preds = %block_0xc.i
  %450 = xor i32 %433, %432
  br label %Handler_0x1a30.exit.i6

451:                                              ; preds = %block_0xc.i
  %452 = and i32 %432, 65535
  %453 = xor i32 %452, 65535
  br label %Handler_0x1a30.exit.i6

454:                                              ; preds = %block_0xc.i
  %455 = and i32 %433, 15
  %456 = trunc nuw nsw i32 %455 to i8
  switch i8 %456, label %457 [
    i8 0, label %Handler_0x1a30.exit.i6
    i8 1, label %462
  ]

457:                                              ; preds = %454
  %458 = add nsw i32 %455, -1
  %459 = zext nneg i32 %458 to i64
  %460 = shl nuw nsw i64 %438, %459
  %461 = trunc i64 %460 to i32
  br label %462

462:                                              ; preds = %457, %454
  %463 = phi i32 [ %461, %457 ], [ %432, %454 ]
  %464 = shl i32 %463, 1
  br label %Handler_0x1a30.exit.i6

465:                                              ; preds = %block_0xc.i
  %466 = and i32 %433, 15
  %467 = trunc nuw nsw i32 %466 to i8
  switch i8 %467, label %470 [
    i8 0, label %Handler_0x1a30.exit.i6
    i8 1, label %468
  ]

468:                                              ; preds = %465
  %469 = lshr i32 %432, 1
  br label %Handler_0x1a30.exit.i6

470:                                              ; preds = %465
  %471 = add nsw i32 %466, -1
  %472 = zext nneg i32 %471 to i64
  %473 = lshr i64 %438, %472
  %474 = lshr i64 %473, 1
  %475 = trunc nuw nsw i64 %474 to i32
  br label %Handler_0x1a30.exit.i6

476:                                              ; preds = %block_0xc.i
  unreachable

Handler_0x1a30.exit.i6:                           ; preds = %470, %468, %465, %462, %454, %451, %449, %447, %445, %443, %441
  %477 = phi i32 [ %469, %468 ], [ %442, %441 ], [ %444, %443 ], [ %446, %445 ], [ %448, %447 ], [ %450, %449 ], [ %453, %451 ], [ %432, %454 ], [ %464, %462 ], [ %432, %465 ], [ %475, %470 ]
  store i32 %477, ptr %14, align 1, !alias.scope !2748
  store i32 %60, ptr %58, align 1, !alias.scope !2751
  %478 = icmp ugt i32 %430, %429
  br i1 %478, label %inst_0x1dba.i.i13, label %Handler_0x1d90.exit.i7

inst_0x1dba.i.i13:                                ; preds = %Handler_0x1a30.exit.i6
  tail call void @exit(i32 1) #15
  unreachable

Handler_0x1d90.exit.i7:                           ; preds = %Handler_0x1a30.exit.i6
  %479 = load i64, ptr %66, align 1, !alias.scope !2754
  %480 = load i32, ptr %68, align 1, !alias.scope !2757
  %481 = trunc i32 %480 to i16
  %482 = getelementptr inbounds nuw i8, ptr %4, i64 %479
  store i16 %481, ptr %482, align 1, !alias.scope !2760
  %483 = load i16, ptr %435, align 1, !alias.scope !2763
  %484 = zext i16 %483 to i32
  store i32 %484, ptr %388, align 1, !alias.scope !2766
  %485 = load i64, ptr %389, align 1, !alias.scope !2769
  %486 = getelementptr inbounds nuw i8, ptr %4, i64 %485
  %487 = load i16, ptr %486, align 1, !alias.scope !2772
  %488 = zext i16 %487 to i32
  store i32 %488, ptr %390, align 1, !alias.scope !2775
  store i32 2, ptr %192, align 1, !alias.scope !2778
  %489 = load i32, ptr %193, align 1, !alias.scope !2781
  %490 = load i32, ptr %391, align 1, !alias.scope !2784
  %491 = zext i32 %490 to i64
  %492 = load i64, ptr %392, align 1, !alias.scope !2787
  %493 = add i64 %492, -6368
  %494 = tail call i64 @llvm.fshl.i64(i64 %493, i64 %493, i64 60)
  switch i64 %494, label %530 [
    i64 0, label %495
    i64 1, label %497
    i64 2, label %499
    i64 3, label %501
    i64 4, label %503
    i64 5, label %505
    i64 6, label %508
    i64 7, label %519
  ]

495:                                              ; preds = %Handler_0x1d90.exit.i7
  %496 = add i32 %490, %489
  br label %Handler_0x1a30.exit1.i8

497:                                              ; preds = %Handler_0x1d90.exit.i7
  %498 = sub i32 %490, %489
  br label %Handler_0x1a30.exit1.i8

499:                                              ; preds = %Handler_0x1d90.exit.i7
  %500 = and i32 %490, %489
  br label %Handler_0x1a30.exit1.i8

501:                                              ; preds = %Handler_0x1d90.exit.i7
  %502 = or i32 %490, %489
  br label %Handler_0x1a30.exit1.i8

503:                                              ; preds = %Handler_0x1d90.exit.i7
  %504 = xor i32 %490, %489
  br label %Handler_0x1a30.exit1.i8

505:                                              ; preds = %Handler_0x1d90.exit.i7
  %506 = and i32 %490, 65535
  %507 = xor i32 %506, 65535
  br label %Handler_0x1a30.exit1.i8

508:                                              ; preds = %Handler_0x1d90.exit.i7
  %509 = and i32 %489, 15
  %510 = trunc nuw nsw i32 %509 to i8
  switch i8 %510, label %511 [
    i8 0, label %Handler_0x1a30.exit1.i8
    i8 1, label %516
  ]

511:                                              ; preds = %508
  %512 = add nsw i32 %509, -1
  %513 = zext nneg i32 %512 to i64
  %514 = shl nuw nsw i64 %491, %513
  %515 = trunc i64 %514 to i32
  br label %516

516:                                              ; preds = %511, %508
  %517 = phi i32 [ %515, %511 ], [ %490, %508 ]
  %518 = shl i32 %517, 1
  br label %Handler_0x1a30.exit1.i8

519:                                              ; preds = %Handler_0x1d90.exit.i7
  %520 = and i32 %489, 15
  %521 = trunc nuw nsw i32 %520 to i8
  switch i8 %521, label %524 [
    i8 0, label %Handler_0x1a30.exit1.i8
    i8 1, label %522
  ]

522:                                              ; preds = %519
  %523 = lshr i32 %490, 1
  br label %Handler_0x1a30.exit1.i8

524:                                              ; preds = %519
  %525 = add nsw i32 %520, -1
  %526 = zext nneg i32 %525 to i64
  %527 = lshr i64 %491, %526
  %528 = lshr i64 %527, 1
  %529 = trunc nuw nsw i64 %528 to i32
  br label %Handler_0x1a30.exit1.i8

530:                                              ; preds = %Handler_0x1d90.exit.i7
  unreachable

Handler_0x1a30.exit1.i8:                          ; preds = %524, %522, %519, %516, %508, %505, %503, %501, %499, %497, %495
  %531 = phi i32 [ %523, %522 ], [ %496, %495 ], [ %498, %497 ], [ %500, %499 ], [ %502, %501 ], [ %504, %503 ], [ %507, %505 ], [ %490, %508 ], [ %518, %516 ], [ %490, %519 ], [ %529, %524 ]
  store i32 %531, ptr %391, align 1, !alias.scope !2790
  %532 = load i32, ptr %393, align 1, !alias.scope !2793
  %533 = and i32 %532, 255
  store i32 %533, ptr %393, align 1, !alias.scope !2796
  %534 = load i32, ptr %394, align 1, !alias.scope !2799
  %535 = zext i32 %534 to i64
  %536 = add nuw nsw i64 %535, 2
  %537 = load i32, ptr %395, align 1, !alias.scope !2802
  %538 = zext i32 %537 to i64
  %539 = icmp samesign ugt i64 %536, %538
  br i1 %539, label %inst_0x1dba.i2.i12, label %Handler_0x1d90.exit3.i9

inst_0x1dba.i2.i12:                               ; preds = %Handler_0x1a30.exit1.i8
  tail call void @exit(i32 1) #15
  unreachable

Handler_0x1d90.exit3.i9:                          ; preds = %Handler_0x1a30.exit1.i8
  %540 = load i64, ptr %396, align 1, !alias.scope !2805
  %541 = load i32, ptr %397, align 1, !alias.scope !2808
  %542 = zext i32 %541 to i64
  %543 = load i32, ptr %398, align 1, !alias.scope !2811
  %544 = trunc i32 %543 to i8
  %545 = getelementptr i8, ptr %4, i64 %540
  %546 = getelementptr i8, ptr %545, i64 %542
  store i8 %544, ptr %546, align 1, !alias.scope !2814
  %547 = zext i32 %531 to i64
  switch i64 %440, label %583 [
    i64 0, label %548
    i64 1, label %550
    i64 2, label %552
    i64 3, label %554
    i64 4, label %556
    i64 5, label %558
    i64 6, label %561
    i64 7, label %572
  ]

548:                                              ; preds = %Handler_0x1d90.exit3.i9
  %549 = add i32 %531, %489
  br label %Handler_0x1a30.exit4.i10

550:                                              ; preds = %Handler_0x1d90.exit3.i9
  %551 = sub i32 %531, %489
  br label %Handler_0x1a30.exit4.i10

552:                                              ; preds = %Handler_0x1d90.exit3.i9
  %553 = and i32 %531, %489
  br label %Handler_0x1a30.exit4.i10

554:                                              ; preds = %Handler_0x1d90.exit3.i9
  %555 = or i32 %531, %489
  br label %Handler_0x1a30.exit4.i10

556:                                              ; preds = %Handler_0x1d90.exit3.i9
  %557 = xor i32 %531, %489
  br label %Handler_0x1a30.exit4.i10

558:                                              ; preds = %Handler_0x1d90.exit3.i9
  %559 = and i32 %531, 65535
  %560 = xor i32 %559, 65535
  br label %Handler_0x1a30.exit4.i10

561:                                              ; preds = %Handler_0x1d90.exit3.i9
  %562 = and i32 %489, 15
  %563 = trunc nuw nsw i32 %562 to i8
  switch i8 %563, label %564 [
    i8 0, label %Handler_0x1a30.exit4.i10
    i8 1, label %569
  ]

564:                                              ; preds = %561
  %565 = add nsw i32 %562, -1
  %566 = zext nneg i32 %565 to i64
  %567 = shl nuw nsw i64 %547, %566
  %568 = trunc i64 %567 to i32
  br label %569

569:                                              ; preds = %564, %561
  %570 = phi i32 [ %568, %564 ], [ %531, %561 ]
  %571 = shl i32 %570, 1
  br label %Handler_0x1a30.exit4.i10

572:                                              ; preds = %Handler_0x1d90.exit3.i9
  %573 = and i32 %489, 15
  %574 = trunc nuw nsw i32 %573 to i8
  switch i8 %574, label %577 [
    i8 0, label %Handler_0x1a30.exit4.i10
    i8 1, label %575
  ]

575:                                              ; preds = %572
  %576 = lshr i32 %531, 1
  br label %Handler_0x1a30.exit4.i10

577:                                              ; preds = %572
  %578 = add nsw i32 %573, -1
  %579 = zext nneg i32 %578 to i64
  %580 = lshr i64 %547, %579
  %581 = lshr i64 %580, 1
  %582 = trunc nuw nsw i64 %581 to i32
  br label %Handler_0x1a30.exit4.i10

583:                                              ; preds = %Handler_0x1d90.exit3.i9
  unreachable

Handler_0x1a30.exit4.i10:                         ; preds = %577, %575, %572, %569, %561, %558, %556, %554, %552, %550, %548
  %584 = phi i32 [ %576, %575 ], [ %549, %548 ], [ %551, %550 ], [ %553, %552 ], [ %555, %554 ], [ %557, %556 ], [ %560, %558 ], [ %531, %561 ], [ %571, %569 ], [ %531, %572 ], [ %582, %577 ]
  store i32 %584, ptr %233, align 1, !alias.scope !2817
  store i32 8, ptr %192, align 1, !alias.scope !2820
  %585 = zext i32 %428 to i64
  %586 = load i64, ptr %399, align 1, !alias.scope !2823
  %587 = add i64 %586, -6368
  %588 = tail call i64 @llvm.fshl.i64(i64 %587, i64 %587, i64 60)
  switch i64 %588, label %624 [
    i64 0, label %589
    i64 1, label %591
    i64 2, label %593
    i64 3, label %595
    i64 4, label %597
    i64 5, label %599
    i64 6, label %602
    i64 7, label %613
  ]

589:                                              ; preds = %Handler_0x1a30.exit4.i10
  %590 = add i32 %489, %428
  br label %Handler_0x1a30.exit5.i11

591:                                              ; preds = %Handler_0x1a30.exit4.i10
  %592 = sub i32 %428, %489
  br label %Handler_0x1a30.exit5.i11

593:                                              ; preds = %Handler_0x1a30.exit4.i10
  %594 = and i32 %489, %428
  br label %Handler_0x1a30.exit5.i11

595:                                              ; preds = %Handler_0x1a30.exit4.i10
  %596 = or i32 %489, %428
  br label %Handler_0x1a30.exit5.i11

597:                                              ; preds = %Handler_0x1a30.exit4.i10
  %598 = xor i32 %489, %428
  br label %Handler_0x1a30.exit5.i11

599:                                              ; preds = %Handler_0x1a30.exit4.i10
  %600 = and i32 %428, 65535
  %601 = xor i32 %600, 65535
  br label %Handler_0x1a30.exit5.i11

602:                                              ; preds = %Handler_0x1a30.exit4.i10
  %603 = and i32 %489, 15
  %604 = trunc nuw nsw i32 %603 to i8
  switch i8 %604, label %605 [
    i8 0, label %Handler_0x1a30.exit5.i11
    i8 1, label %610
  ]

605:                                              ; preds = %602
  %606 = add nsw i32 %603, -1
  %607 = zext nneg i32 %606 to i64
  %608 = shl nuw nsw i64 %585, %607
  %609 = trunc i64 %608 to i32
  br label %610

610:                                              ; preds = %605, %602
  %611 = phi i32 [ %609, %605 ], [ %428, %602 ]
  %612 = shl i32 %611, 1
  br label %Handler_0x1a30.exit5.i11

613:                                              ; preds = %Handler_0x1a30.exit4.i10
  %614 = and i32 %489, 15
  %615 = trunc nuw nsw i32 %614 to i8
  switch i8 %615, label %618 [
    i8 0, label %Handler_0x1a30.exit5.i11
    i8 1, label %616
  ]

616:                                              ; preds = %613
  %617 = lshr i32 %428, 1
  br label %Handler_0x1a30.exit5.i11

618:                                              ; preds = %613
  %619 = add nsw i32 %614, -1
  %620 = zext nneg i32 %619 to i64
  %621 = lshr i64 %585, %620
  %622 = lshr i64 %621, 1
  %623 = trunc nuw nsw i64 %622 to i32
  br label %Handler_0x1a30.exit5.i11

624:                                              ; preds = %Handler_0x1a30.exit4.i10
  unreachable

Handler_0x1a30.exit5.i11:                         ; preds = %618, %616, %613, %610, %602, %599, %597, %595, %593, %591, %589
  %625 = phi i32 [ %617, %616 ], [ %590, %589 ], [ %592, %591 ], [ %594, %593 ], [ %596, %595 ], [ %598, %597 ], [ %601, %599 ], [ %428, %602 ], [ %612, %610 ], [ %428, %613 ], [ %623, %618 ]
  store i32 %625, ptr %193, align 1, !alias.scope !2826
  %626 = load i64, ptr %396, align 1, !alias.scope !2829
  %627 = load i32, ptr %400, align 1, !alias.scope !2832
  %628 = zext i32 %627 to i64
  %629 = load i32, ptr %401, align 1, !alias.scope !2835
  %630 = trunc i32 %629 to i8
  %631 = getelementptr i8, ptr %4, i64 %626
  %632 = getelementptr i8, ptr %631, i64 %628
  store i8 %630, ptr %632, align 1, !alias.scope !2838
  %633 = load i64, ptr %402, align 1, !alias.scope !2841
  %634 = load i32, ptr %403, align 1, !alias.scope !2844
  %635 = trunc i32 %634 to i16
  %636 = getelementptr inbounds nuw i8, ptr %4, i64 %633
  store i16 %635, ptr %636, align 1, !alias.scope !2847
  %637 = load i16, ptr %435, align 1, !alias.scope !2850
  %638 = zext i16 %637 to i32
  store i32 %638, ptr %10, align 1, !alias.scope !2853
  store i32 66, ptr %11, align 1, !alias.scope !2856
  %639 = zext i32 %477 to i64
  switch i64 %440, label %675 [
    i64 0, label %640
    i64 1, label %642
    i64 2, label %644
    i64 3, label %646
    i64 4, label %648
    i64 5, label %650
    i64 6, label %653
    i64 7, label %664
  ]

640:                                              ; preds = %Handler_0x1a30.exit5.i11
  %641 = add i32 %477, %433
  br label %Handler_0x1a30.exit6.i

642:                                              ; preds = %Handler_0x1a30.exit5.i11
  %643 = sub i32 %477, %433
  br label %Handler_0x1a30.exit6.i

644:                                              ; preds = %Handler_0x1a30.exit5.i11
  %645 = and i32 %477, %433
  br label %Handler_0x1a30.exit6.i

646:                                              ; preds = %Handler_0x1a30.exit5.i11
  %647 = or i32 %477, %433
  br label %Handler_0x1a30.exit6.i

648:                                              ; preds = %Handler_0x1a30.exit5.i11
  %649 = xor i32 %477, %433
  br label %Handler_0x1a30.exit6.i

650:                                              ; preds = %Handler_0x1a30.exit5.i11
  %651 = and i32 %477, 65535
  %652 = xor i32 %651, 65535
  br label %Handler_0x1a30.exit6.i

653:                                              ; preds = %Handler_0x1a30.exit5.i11
  %654 = and i32 %433, 15
  %655 = trunc nuw nsw i32 %654 to i8
  switch i8 %655, label %656 [
    i8 0, label %Handler_0x1a30.exit6.i
    i8 1, label %661
  ]

656:                                              ; preds = %653
  %657 = add nsw i32 %654, -1
  %658 = zext nneg i32 %657 to i64
  %659 = shl nuw nsw i64 %639, %658
  %660 = trunc i64 %659 to i32
  br label %661

661:                                              ; preds = %656, %653
  %662 = phi i32 [ %660, %656 ], [ %477, %653 ]
  %663 = shl i32 %662, 1
  br label %Handler_0x1a30.exit6.i

664:                                              ; preds = %Handler_0x1a30.exit5.i11
  %665 = and i32 %433, 15
  %666 = trunc nuw nsw i32 %665 to i8
  switch i8 %666, label %669 [
    i8 0, label %Handler_0x1a30.exit6.i
    i8 1, label %667
  ]

667:                                              ; preds = %664
  %668 = lshr i32 %477, 1
  br label %Handler_0x1a30.exit6.i

669:                                              ; preds = %664
  %670 = add nsw i32 %665, -1
  %671 = zext nneg i32 %670 to i64
  %672 = lshr i64 %639, %671
  %673 = lshr i64 %672, 1
  %674 = trunc nuw nsw i64 %673 to i32
  br label %Handler_0x1a30.exit6.i

675:                                              ; preds = %Handler_0x1a30.exit5.i11
  unreachable

Handler_0x1a30.exit6.i:                           ; preds = %669, %667, %664, %661, %653, %650, %648, %646, %644, %642, %640
  %676 = phi i32 [ %668, %667 ], [ %641, %640 ], [ %643, %642 ], [ %645, %644 ], [ %647, %646 ], [ %649, %648 ], [ %652, %650 ], [ %477, %653 ], [ %663, %661 ], [ %477, %664 ], [ %674, %669 ]
  store i32 %676, ptr %14, align 1, !alias.scope !2859
  store i32 %60, ptr %58, align 1, !alias.scope !2862
  %677 = icmp ult i32 %430, %429
  br i1 %677, label %__block_stub_0.22.exit, label %inst_0x1dba.i7.i

inst_0x1dba.i7.i:                                 ; preds = %Handler_0x1a30.exit6.i
  tail call void @exit(i32 1) #15
  unreachable

__block_stub_0.22.exit:                           ; preds = %Handler_0x1a30.exit6.i
  %678 = load i64, ptr %66, align 1, !alias.scope !2865
  %679 = load i32, ptr %68, align 1, !alias.scope !2868
  %680 = trunc i32 %679 to i16
  %681 = getelementptr inbounds nuw i8, ptr %4, i64 %678
  store i16 %680, ptr %681, align 1, !alias.scope !2871
  store i16 12, ptr %0, align 2, !alias.scope !2583
  store i16 14, ptr %1, align 2, !alias.scope !2583
  store i16 66, ptr %2, align 2, !alias.scope !2583
  store i16 2, ptr %3, align 2, !alias.scope !2583
  store i16 81, ptr %4, align 2, !alias.scope !2583
  %682 = load i16, ptr %435, align 1, !alias.scope !2874
  %683 = zext i16 %682 to i32
  store i32 %683, ptr %10, align 1, !alias.scope !2877
  store i32 2, ptr %11, align 1, !alias.scope !2880
  %684 = zext i32 %676 to i64
  switch i64 %440, label %720 [
    i64 0, label %685
    i64 1, label %687
    i64 2, label %689
    i64 3, label %691
    i64 4, label %693
    i64 5, label %695
    i64 6, label %698
    i64 7, label %709
  ]

685:                                              ; preds = %__block_stub_0.22.exit
  %686 = add i32 %676, %433
  br label %Handler_0x1d90.exit.i15

687:                                              ; preds = %__block_stub_0.22.exit
  %688 = sub i32 %676, %433
  br label %Handler_0x1d90.exit.i15

689:                                              ; preds = %__block_stub_0.22.exit
  %690 = and i32 %676, %433
  br label %Handler_0x1d90.exit.i15

691:                                              ; preds = %__block_stub_0.22.exit
  %692 = or i32 %676, %433
  br label %Handler_0x1d90.exit.i15

693:                                              ; preds = %__block_stub_0.22.exit
  %694 = xor i32 %676, %433
  br label %Handler_0x1d90.exit.i15

695:                                              ; preds = %__block_stub_0.22.exit
  %696 = and i32 %676, 65535
  %697 = xor i32 %696, 65535
  br label %Handler_0x1d90.exit.i15

698:                                              ; preds = %__block_stub_0.22.exit
  %699 = and i32 %433, 15
  %700 = trunc nuw nsw i32 %699 to i8
  switch i8 %700, label %701 [
    i8 0, label %Handler_0x1d90.exit.i15
    i8 1, label %706
  ]

701:                                              ; preds = %698
  %702 = add nsw i32 %699, -1
  %703 = zext nneg i32 %702 to i64
  %704 = shl nuw nsw i64 %684, %703
  %705 = trunc i64 %704 to i32
  br label %706

706:                                              ; preds = %701, %698
  %707 = phi i32 [ %705, %701 ], [ %676, %698 ]
  %708 = shl i32 %707, 1
  br label %Handler_0x1d90.exit.i15

709:                                              ; preds = %__block_stub_0.22.exit
  %710 = and i32 %433, 15
  %711 = trunc nuw nsw i32 %710 to i8
  switch i8 %711, label %714 [
    i8 0, label %Handler_0x1d90.exit.i15
    i8 1, label %712
  ]

712:                                              ; preds = %709
  %713 = lshr i32 %676, 1
  br label %Handler_0x1d90.exit.i15

714:                                              ; preds = %709
  %715 = add nsw i32 %710, -1
  %716 = zext nneg i32 %715 to i64
  %717 = lshr i64 %684, %716
  %718 = lshr i64 %717, 1
  %719 = trunc nuw nsw i64 %718 to i32
  br label %Handler_0x1d90.exit.i15

720:                                              ; preds = %__block_stub_0.22.exit
  unreachable

Handler_0x1d90.exit.i15:                          ; preds = %685, %687, %689, %691, %693, %695, %698, %706, %709, %712, %714
  %721 = phi i32 [ %713, %712 ], [ %686, %685 ], [ %688, %687 ], [ %690, %689 ], [ %692, %691 ], [ %694, %693 ], [ %697, %695 ], [ %676, %698 ], [ %708, %706 ], [ %676, %709 ], [ %719, %714 ]
  store i32 %721, ptr %14, align 1, !alias.scope !2883
  store i32 %60, ptr %58, align 1, !alias.scope !2886
  %722 = load i64, ptr %66, align 1, !alias.scope !2889
  %723 = load i32, ptr %68, align 1, !alias.scope !2892
  %724 = trunc i32 %723 to i16
  %725 = getelementptr inbounds nuw i8, ptr %4, i64 %722
  store i16 %724, ptr %725, align 1, !alias.scope !2895
  %726 = load i16, ptr %404, align 1, !alias.scope !2898
  %727 = zext i16 %726 to i32
  %728 = load i16, ptr %486, align 1, !alias.scope !2901
  %729 = zext i16 %728 to i32
  store i32 %729, ptr %390, align 1, !alias.scope !2904
  switch i64 %494, label %765 [
    i64 0, label %730
    i64 1, label %732
    i64 2, label %734
    i64 3, label %736
    i64 4, label %738
    i64 5, label %740
    i64 6, label %743
    i64 7, label %754
  ]

730:                                              ; preds = %Handler_0x1d90.exit.i15
  %731 = add i32 %625, %531
  br label %Handler_0x1d90.exit3.i17

732:                                              ; preds = %Handler_0x1d90.exit.i15
  %733 = sub i32 %531, %625
  br label %Handler_0x1d90.exit3.i17

734:                                              ; preds = %Handler_0x1d90.exit.i15
  %735 = and i32 %625, %531
  br label %Handler_0x1d90.exit3.i17

736:                                              ; preds = %Handler_0x1d90.exit.i15
  %737 = or i32 %625, %531
  br label %Handler_0x1d90.exit3.i17

738:                                              ; preds = %Handler_0x1d90.exit.i15
  %739 = xor i32 %625, %531
  br label %Handler_0x1d90.exit3.i17

740:                                              ; preds = %Handler_0x1d90.exit.i15
  %741 = and i32 %531, 65535
  %742 = xor i32 %741, 65535
  br label %Handler_0x1d90.exit3.i17

743:                                              ; preds = %Handler_0x1d90.exit.i15
  %744 = and i32 %625, 15
  %745 = trunc nuw nsw i32 %744 to i8
  switch i8 %745, label %746 [
    i8 0, label %Handler_0x1d90.exit3.i17
    i8 1, label %751
  ]

746:                                              ; preds = %743
  %747 = add nsw i32 %744, -1
  %748 = zext nneg i32 %747 to i64
  %749 = shl nuw nsw i64 %547, %748
  %750 = trunc i64 %749 to i32
  br label %751

751:                                              ; preds = %746, %743
  %752 = phi i32 [ %750, %746 ], [ %531, %743 ]
  %753 = shl i32 %752, 1
  br label %Handler_0x1d90.exit3.i17

754:                                              ; preds = %Handler_0x1d90.exit.i15
  %755 = and i32 %625, 15
  %756 = trunc nuw nsw i32 %755 to i8
  switch i8 %756, label %759 [
    i8 0, label %Handler_0x1d90.exit3.i17
    i8 1, label %757
  ]

757:                                              ; preds = %754
  %758 = lshr i32 %531, 1
  br label %Handler_0x1d90.exit3.i17

759:                                              ; preds = %754
  %760 = add nsw i32 %755, -1
  %761 = zext nneg i32 %760 to i64
  %762 = lshr i64 %547, %761
  %763 = lshr i64 %762, 1
  %764 = trunc nuw nsw i64 %763 to i32
  br label %Handler_0x1d90.exit3.i17

765:                                              ; preds = %Handler_0x1d90.exit.i15
  unreachable

Handler_0x1d90.exit3.i17:                         ; preds = %730, %732, %734, %736, %738, %740, %743, %751, %754, %757, %759
  %766 = phi i32 [ %758, %757 ], [ %731, %730 ], [ %733, %732 ], [ %735, %734 ], [ %737, %736 ], [ %739, %738 ], [ %742, %740 ], [ %531, %743 ], [ %753, %751 ], [ %531, %754 ], [ %764, %759 ]
  store i32 %766, ptr %391, align 1, !alias.scope !2907
  store i32 %533, ptr %393, align 1, !alias.scope !2910
  %767 = load i64, ptr %396, align 1, !alias.scope !2913
  %768 = load i32, ptr %397, align 1, !alias.scope !2916
  %769 = zext i32 %768 to i64
  %770 = load i32, ptr %398, align 1, !alias.scope !2919
  %771 = trunc i32 %770 to i8
  %772 = getelementptr i8, ptr %4, i64 %767
  %773 = getelementptr i8, ptr %772, i64 %769
  store i8 %771, ptr %773, align 1, !alias.scope !2922
  %774 = zext i32 %766 to i64
  switch i64 %440, label %810 [
    i64 0, label %775
    i64 1, label %777
    i64 2, label %779
    i64 3, label %781
    i64 4, label %783
    i64 5, label %785
    i64 6, label %788
    i64 7, label %799
  ]

775:                                              ; preds = %Handler_0x1d90.exit3.i17
  %776 = add i32 %766, %625
  br label %Handler_0x1a30.exit4.i18

777:                                              ; preds = %Handler_0x1d90.exit3.i17
  %778 = sub i32 %766, %625
  br label %Handler_0x1a30.exit4.i18

779:                                              ; preds = %Handler_0x1d90.exit3.i17
  %780 = and i32 %766, %625
  br label %Handler_0x1a30.exit4.i18

781:                                              ; preds = %Handler_0x1d90.exit3.i17
  %782 = or i32 %766, %625
  br label %Handler_0x1a30.exit4.i18

783:                                              ; preds = %Handler_0x1d90.exit3.i17
  %784 = xor i32 %766, %625
  br label %Handler_0x1a30.exit4.i18

785:                                              ; preds = %Handler_0x1d90.exit3.i17
  %786 = and i32 %766, 65535
  %787 = xor i32 %786, 65535
  br label %Handler_0x1a30.exit4.i18

788:                                              ; preds = %Handler_0x1d90.exit3.i17
  %789 = and i32 %625, 15
  %790 = trunc nuw nsw i32 %789 to i8
  switch i8 %790, label %791 [
    i8 0, label %Handler_0x1a30.exit4.i18
    i8 1, label %796
  ]

791:                                              ; preds = %788
  %792 = add nsw i32 %789, -1
  %793 = zext nneg i32 %792 to i64
  %794 = shl nuw nsw i64 %774, %793
  %795 = trunc i64 %794 to i32
  br label %796

796:                                              ; preds = %791, %788
  %797 = phi i32 [ %795, %791 ], [ %766, %788 ]
  %798 = shl i32 %797, 1
  br label %Handler_0x1a30.exit4.i18

799:                                              ; preds = %Handler_0x1d90.exit3.i17
  %800 = and i32 %625, 15
  %801 = trunc nuw nsw i32 %800 to i8
  switch i8 %801, label %804 [
    i8 0, label %Handler_0x1a30.exit4.i18
    i8 1, label %802
  ]

802:                                              ; preds = %799
  %803 = lshr i32 %766, 1
  br label %Handler_0x1a30.exit4.i18

804:                                              ; preds = %799
  %805 = add nsw i32 %800, -1
  %806 = zext nneg i32 %805 to i64
  %807 = lshr i64 %774, %806
  %808 = lshr i64 %807, 1
  %809 = trunc nuw nsw i64 %808 to i32
  br label %Handler_0x1a30.exit4.i18

810:                                              ; preds = %Handler_0x1d90.exit3.i17
  unreachable

Handler_0x1a30.exit4.i18:                         ; preds = %804, %802, %799, %796, %788, %785, %783, %781, %779, %777, %775
  %811 = phi i32 [ %803, %802 ], [ %776, %775 ], [ %778, %777 ], [ %780, %779 ], [ %782, %781 ], [ %784, %783 ], [ %787, %785 ], [ %766, %788 ], [ %798, %796 ], [ %766, %799 ], [ %809, %804 ]
  store i32 %811, ptr %233, align 1, !alias.scope !2925
  store i32 8, ptr %192, align 1, !alias.scope !2928
  switch i64 %588, label %847 [
    i64 0, label %812
    i64 1, label %814
    i64 2, label %816
    i64 3, label %818
    i64 4, label %820
    i64 5, label %822
    i64 6, label %825
    i64 7, label %836
  ]

812:                                              ; preds = %Handler_0x1a30.exit4.i18
  %813 = add i32 %625, %428
  br label %__block_stub_0.12.exit

814:                                              ; preds = %Handler_0x1a30.exit4.i18
  %815 = sub i32 %428, %625
  br label %__block_stub_0.12.exit

816:                                              ; preds = %Handler_0x1a30.exit4.i18
  %817 = and i32 %625, %428
  br label %__block_stub_0.12.exit

818:                                              ; preds = %Handler_0x1a30.exit4.i18
  %819 = or i32 %625, %428
  br label %__block_stub_0.12.exit

820:                                              ; preds = %Handler_0x1a30.exit4.i18
  %821 = xor i32 %625, %428
  br label %__block_stub_0.12.exit

822:                                              ; preds = %Handler_0x1a30.exit4.i18
  %823 = and i32 %428, 65535
  %824 = xor i32 %823, 65535
  br label %__block_stub_0.12.exit

825:                                              ; preds = %Handler_0x1a30.exit4.i18
  %826 = and i32 %625, 15
  %827 = trunc nuw nsw i32 %826 to i8
  switch i8 %827, label %828 [
    i8 0, label %__block_stub_0.12.exit
    i8 1, label %833
  ]

828:                                              ; preds = %825
  %829 = add nsw i32 %826, -1
  %830 = zext nneg i32 %829 to i64
  %831 = shl nuw nsw i64 %585, %830
  %832 = trunc i64 %831 to i32
  br label %833

833:                                              ; preds = %828, %825
  %834 = phi i32 [ %832, %828 ], [ %428, %825 ]
  %835 = shl i32 %834, 1
  br label %__block_stub_0.12.exit

836:                                              ; preds = %Handler_0x1a30.exit4.i18
  %837 = and i32 %625, 15
  %838 = trunc nuw nsw i32 %837 to i8
  switch i8 %838, label %841 [
    i8 0, label %__block_stub_0.12.exit
    i8 1, label %839
  ]

839:                                              ; preds = %836
  %840 = lshr i32 %428, 1
  br label %__block_stub_0.12.exit

841:                                              ; preds = %836
  %842 = add nsw i32 %837, -1
  %843 = zext nneg i32 %842 to i64
  %844 = lshr i64 %585, %843
  %845 = lshr i64 %844, 1
  %846 = trunc nuw nsw i64 %845 to i32
  br label %__block_stub_0.12.exit

847:                                              ; preds = %Handler_0x1a30.exit4.i18
  unreachable

__block_stub_0.12.exit:                           ; preds = %812, %814, %816, %818, %820, %822, %825, %833, %836, %839, %841
  %848 = phi i32 [ %840, %839 ], [ %813, %812 ], [ %815, %814 ], [ %817, %816 ], [ %819, %818 ], [ %821, %820 ], [ %824, %822 ], [ %428, %825 ], [ %835, %833 ], [ %428, %836 ], [ %846, %841 ]
  store i32 %848, ptr %193, align 1, !alias.scope !2931
  %849 = load i64, ptr %396, align 1, !alias.scope !2934
  %850 = load i32, ptr %400, align 1, !alias.scope !2937
  %851 = zext i32 %850 to i64
  %852 = load i32, ptr %401, align 1, !alias.scope !2940
  %853 = trunc i32 %852 to i8
  %854 = getelementptr i8, ptr %4, i64 %849
  %855 = getelementptr i8, ptr %854, i64 %851
  store i8 %853, ptr %855, align 1, !alias.scope !2943
  %856 = load i64, ptr %402, align 1, !alias.scope !2946
  %857 = load i32, ptr %403, align 1, !alias.scope !2949
  %858 = trunc i32 %857 to i16
  %859 = getelementptr inbounds nuw i8, ptr %4, i64 %856
  store i16 %858, ptr %859, align 1, !alias.scope !2952
  %860 = load i16, ptr %435, align 1, !alias.scope !2955
  %861 = zext i16 %860 to i32
  store i32 %861, ptr %10, align 1, !alias.scope !2958
  %862 = zext i32 %721 to i64
  switch i64 %440, label %903 [
    i64 0, label %904
    i64 1, label %915
    i64 2, label %926
    i64 3, label %936
    i64 4, label %946
    i64 5, label %955
    i64 6, label %863
    i64 7, label %883
  ]

863:                                              ; preds = %__block_stub_0.12.exit
  %864 = and i32 %433, 15
  %865 = trunc nuw nsw i32 %864 to i8
  switch i8 %865, label %965 [
    i8 0, label %.thread218
    i8 1, label %.thread220
  ]

.thread220:                                       ; preds = %863
  %866 = shl i32 %721, 1
  %867 = load i64, ptr %66, align 1, !alias.scope !2961
  %868 = load i32, ptr %68, align 1, !alias.scope !2964
  %869 = trunc i32 %868 to i16
  %870 = getelementptr inbounds nuw i8, ptr %4, i64 %867
  store i16 %869, ptr %870, align 1, !alias.scope !2967
  %871 = load i16, ptr %405, align 1, !alias.scope !2970
  %872 = load i32, ptr %76, align 1, !alias.scope !2973
  %873 = load i16, ptr %435, align 1, !alias.scope !2976
  %874 = zext i16 %873 to i32
  store i32 %874, ptr %10, align 1, !alias.scope !2979
  br label %980

.thread218:                                       ; preds = %863
  %875 = load i64, ptr %66, align 1, !alias.scope !2961
  %876 = load i32, ptr %68, align 1, !alias.scope !2964
  %877 = trunc i32 %876 to i16
  %878 = getelementptr inbounds nuw i8, ptr %4, i64 %875
  store i16 %877, ptr %878, align 1, !alias.scope !2967
  %879 = load i16, ptr %405, align 1, !alias.scope !2970
  %880 = load i32, ptr %76, align 1, !alias.scope !2973
  %881 = load i16, ptr %435, align 1, !alias.scope !2976
  %882 = zext i16 %881 to i32
  store i32 %882, ptr %10, align 1, !alias.scope !2979
  br label %Handler_0x1d90.exit.i26

883:                                              ; preds = %__block_stub_0.12.exit
  %884 = and i32 %433, 15
  %885 = trunc nuw nsw i32 %884 to i8
  switch i8 %885, label %985 [
    i8 0, label %.thread221
    i8 1, label %.thread223
  ]

.thread221:                                       ; preds = %883
  %886 = load i64, ptr %66, align 1, !alias.scope !2961
  %887 = load i32, ptr %68, align 1, !alias.scope !2964
  %888 = trunc i32 %887 to i16
  %889 = getelementptr inbounds nuw i8, ptr %4, i64 %886
  store i16 %888, ptr %889, align 1, !alias.scope !2967
  %890 = load i16, ptr %405, align 1, !alias.scope !2970
  %891 = load i32, ptr %76, align 1, !alias.scope !2973
  %892 = load i16, ptr %435, align 1, !alias.scope !2976
  %893 = zext i16 %892 to i32
  store i32 %893, ptr %10, align 1, !alias.scope !2979
  br label %Handler_0x1d90.exit.i26

.thread223:                                       ; preds = %883
  %894 = lshr i32 %721, 2
  %895 = load i64, ptr %66, align 1, !alias.scope !2961
  %896 = load i32, ptr %68, align 1, !alias.scope !2964
  %897 = trunc i32 %896 to i16
  %898 = getelementptr inbounds nuw i8, ptr %4, i64 %895
  store i16 %897, ptr %898, align 1, !alias.scope !2967
  %899 = load i16, ptr %405, align 1, !alias.scope !2970
  %900 = load i32, ptr %76, align 1, !alias.scope !2973
  %901 = load i16, ptr %435, align 1, !alias.scope !2976
  %902 = zext i16 %901 to i32
  store i32 %902, ptr %10, align 1, !alias.scope !2979
  br label %Handler_0x1d90.exit.i26

903:                                              ; preds = %__block_stub_0.12.exit
  unreachable

904:                                              ; preds = %__block_stub_0.12.exit
  %905 = load i64, ptr %66, align 1, !alias.scope !2961
  %906 = load i32, ptr %68, align 1, !alias.scope !2964
  %907 = trunc i32 %906 to i16
  %908 = getelementptr inbounds nuw i8, ptr %4, i64 %905
  store i16 %907, ptr %908, align 1, !alias.scope !2967
  %909 = load i16, ptr %405, align 1, !alias.scope !2970
  %910 = load i32, ptr %76, align 1, !alias.scope !2973
  %911 = load i16, ptr %435, align 1, !alias.scope !2976
  %912 = zext i16 %911 to i32
  store i32 %912, ptr %10, align 1, !alias.scope !2979
  %913 = shl i32 %433, 1
  %914 = add i32 %721, %913
  br label %Handler_0x1d90.exit.i26

915:                                              ; preds = %__block_stub_0.12.exit
  %916 = load i64, ptr %66, align 1, !alias.scope !2961
  %917 = load i32, ptr %68, align 1, !alias.scope !2964
  %918 = trunc i32 %917 to i16
  %919 = getelementptr inbounds nuw i8, ptr %4, i64 %916
  store i16 %918, ptr %919, align 1, !alias.scope !2967
  %920 = load i16, ptr %405, align 1, !alias.scope !2970
  %921 = load i32, ptr %76, align 1, !alias.scope !2973
  %922 = load i16, ptr %435, align 1, !alias.scope !2976
  %923 = zext i16 %922 to i32
  store i32 %923, ptr %10, align 1, !alias.scope !2979
  %924 = shl i32 %433, 1
  %925 = sub i32 %721, %924
  br label %Handler_0x1d90.exit.i26

926:                                              ; preds = %__block_stub_0.12.exit
  %927 = and i32 %721, %433
  %928 = load i64, ptr %66, align 1, !alias.scope !2961
  %929 = load i32, ptr %68, align 1, !alias.scope !2964
  %930 = trunc i32 %929 to i16
  %931 = getelementptr inbounds nuw i8, ptr %4, i64 %928
  store i16 %930, ptr %931, align 1, !alias.scope !2967
  %932 = load i16, ptr %405, align 1, !alias.scope !2970
  %933 = load i32, ptr %76, align 1, !alias.scope !2973
  %934 = load i16, ptr %435, align 1, !alias.scope !2976
  %935 = zext i16 %934 to i32
  store i32 %935, ptr %10, align 1, !alias.scope !2979
  br label %Handler_0x1d90.exit.i26

936:                                              ; preds = %__block_stub_0.12.exit
  %937 = or i32 %721, %433
  %938 = load i64, ptr %66, align 1, !alias.scope !2961
  %939 = load i32, ptr %68, align 1, !alias.scope !2964
  %940 = trunc i32 %939 to i16
  %941 = getelementptr inbounds nuw i8, ptr %4, i64 %938
  store i16 %940, ptr %941, align 1, !alias.scope !2967
  %942 = load i16, ptr %405, align 1, !alias.scope !2970
  %943 = load i32, ptr %76, align 1, !alias.scope !2973
  %944 = load i16, ptr %435, align 1, !alias.scope !2976
  %945 = zext i16 %944 to i32
  store i32 %945, ptr %10, align 1, !alias.scope !2979
  br label %Handler_0x1d90.exit.i26

946:                                              ; preds = %__block_stub_0.12.exit
  %947 = load i64, ptr %66, align 1, !alias.scope !2961
  %948 = load i32, ptr %68, align 1, !alias.scope !2964
  %949 = trunc i32 %948 to i16
  %950 = getelementptr inbounds nuw i8, ptr %4, i64 %947
  store i16 %949, ptr %950, align 1, !alias.scope !2967
  %951 = load i16, ptr %405, align 1, !alias.scope !2970
  %952 = load i32, ptr %76, align 1, !alias.scope !2973
  %953 = load i16, ptr %435, align 1, !alias.scope !2976
  %954 = zext i16 %953 to i32
  store i32 %954, ptr %10, align 1, !alias.scope !2979
  br label %Handler_0x1d90.exit.i26

955:                                              ; preds = %__block_stub_0.12.exit
  %956 = and i32 %721, 65535
  %957 = load i64, ptr %66, align 1, !alias.scope !2961
  %958 = load i32, ptr %68, align 1, !alias.scope !2964
  %959 = trunc i32 %958 to i16
  %960 = getelementptr inbounds nuw i8, ptr %4, i64 %957
  store i16 %959, ptr %960, align 1, !alias.scope !2967
  %961 = load i16, ptr %405, align 1, !alias.scope !2970
  %962 = load i32, ptr %76, align 1, !alias.scope !2973
  %963 = load i16, ptr %435, align 1, !alias.scope !2976
  %964 = zext i16 %963 to i32
  store i32 %964, ptr %10, align 1, !alias.scope !2979
  br label %Handler_0x1d90.exit.i26

965:                                              ; preds = %863
  %966 = add nsw i32 %864, -1
  %967 = zext nneg i32 %966 to i64
  %968 = shl nuw nsw i64 %862, %967
  %969 = shl nuw i64 %968, 1
  %970 = load i64, ptr %66, align 1, !alias.scope !2961
  %971 = load i32, ptr %68, align 1, !alias.scope !2964
  %972 = trunc i32 %971 to i16
  %973 = getelementptr inbounds nuw i8, ptr %4, i64 %970
  store i16 %972, ptr %973, align 1, !alias.scope !2967
  %974 = load i16, ptr %405, align 1, !alias.scope !2970
  %975 = load i32, ptr %76, align 1, !alias.scope !2973
  %976 = load i16, ptr %435, align 1, !alias.scope !2976
  %977 = zext i16 %976 to i32
  store i32 %977, ptr %10, align 1, !alias.scope !2979
  %978 = shl i64 %969, %967
  %979 = trunc i64 %978 to i32
  br label %980

980:                                              ; preds = %.thread220, %965
  %981 = phi i32 [ %975, %965 ], [ %872, %.thread220 ]
  %982 = phi i16 [ %974, %965 ], [ %871, %.thread220 ]
  %983 = phi i32 [ %979, %965 ], [ %866, %.thread220 ]
  %984 = shl i32 %983, 1
  br label %Handler_0x1d90.exit.i26

985:                                              ; preds = %883
  %986 = add nsw i32 %884, -1
  %987 = zext nneg i32 %986 to i64
  %988 = lshr i64 %862, %987
  %989 = lshr i64 %988, 1
  %990 = load i64, ptr %66, align 1, !alias.scope !2961
  %991 = load i32, ptr %68, align 1, !alias.scope !2964
  %992 = trunc i32 %991 to i16
  %993 = getelementptr inbounds nuw i8, ptr %4, i64 %990
  store i16 %992, ptr %993, align 1, !alias.scope !2967
  %994 = load i16, ptr %405, align 1, !alias.scope !2970
  %995 = load i32, ptr %76, align 1, !alias.scope !2973
  %996 = load i16, ptr %435, align 1, !alias.scope !2976
  %997 = zext i16 %996 to i32
  store i32 %997, ptr %10, align 1, !alias.scope !2979
  %998 = lshr i64 %989, %987
  %999 = lshr i64 %998, 1
  %1000 = trunc nuw nsw i64 %999 to i32
  br label %Handler_0x1d90.exit.i26

Handler_0x1d90.exit.i26:                          ; preds = %.thread221, %.thread218, %904, %915, %926, %936, %946, %955, %980, %.thread223, %985
  %1001 = phi i32 [ %900, %.thread223 ], [ %910, %904 ], [ %921, %915 ], [ %933, %926 ], [ %943, %936 ], [ %952, %946 ], [ %962, %955 ], [ %891, %.thread221 ], [ %981, %980 ], [ %880, %.thread218 ], [ %995, %985 ]
  %1002 = phi i16 [ %899, %.thread223 ], [ %909, %904 ], [ %920, %915 ], [ %932, %926 ], [ %942, %936 ], [ %951, %946 ], [ %961, %955 ], [ %890, %.thread221 ], [ %982, %980 ], [ %879, %.thread218 ], [ %994, %985 ]
  %1003 = phi i32 [ %894, %.thread223 ], [ %914, %904 ], [ %925, %915 ], [ %927, %926 ], [ %937, %936 ], [ %721, %946 ], [ %956, %955 ], [ %721, %.thread221 ], [ %984, %980 ], [ %721, %.thread218 ], [ %1000, %985 ]
  %1004 = zext i16 %1002 to i32
  %1005 = trunc i32 %1001 to i16
  %1006 = load i64, ptr %66, align 1, !alias.scope !2982
  %1007 = load i32, ptr %68, align 1, !alias.scope !2985
  %1008 = trunc i32 %1007 to i16
  %1009 = getelementptr inbounds nuw i8, ptr %4, i64 %1006
  store i16 %1008, ptr %1009, align 1, !alias.scope !2988
  %1010 = load i32, ptr %129, align 1, !alias.scope !2991
  %1011 = and i32 %1010, 255
  %1012 = load i32, ptr %132, align 1, !alias.scope !2994
  %1013 = load i64, ptr %241, align 1, !alias.scope !2997
  %1014 = add i64 %1013, -6368
  %1015 = tail call i64 @llvm.fshl.i64(i64 %1014, i64 %1014, i64 60)
  switch i64 %1015, label %1051 [
    i64 0, label %1016
    i64 1, label %1018
    i64 2, label %1020
    i64 3, label %1022
    i64 4, label %1024
    i64 5, label %1026
    i64 6, label %1029
    i64 7, label %1040
  ]

1016:                                             ; preds = %Handler_0x1d90.exit.i26
  %1017 = add i32 %1012, %428
  br label %__block_stub_0.10.exit

1018:                                             ; preds = %Handler_0x1d90.exit.i26
  %1019 = sub i32 %428, %1012
  br label %__block_stub_0.10.exit

1020:                                             ; preds = %Handler_0x1d90.exit.i26
  %1021 = and i32 %1012, %428
  br label %__block_stub_0.10.exit

1022:                                             ; preds = %Handler_0x1d90.exit.i26
  %1023 = or i32 %1012, %428
  br label %__block_stub_0.10.exit

1024:                                             ; preds = %Handler_0x1d90.exit.i26
  %1025 = xor i32 %1012, %428
  br label %__block_stub_0.10.exit

1026:                                             ; preds = %Handler_0x1d90.exit.i26
  %1027 = and i32 %428, 65535
  %1028 = xor i32 %1027, 65535
  br label %__block_stub_0.10.exit

1029:                                             ; preds = %Handler_0x1d90.exit.i26
  %1030 = and i32 %1012, 15
  %1031 = trunc nuw nsw i32 %1030 to i8
  switch i8 %1031, label %1032 [
    i8 0, label %__block_stub_0.10.exit
    i8 1, label %1037
  ]

1032:                                             ; preds = %1029
  %1033 = add nsw i32 %1030, -1
  %1034 = zext nneg i32 %1033 to i64
  %1035 = shl nuw nsw i64 %585, %1034
  %1036 = trunc i64 %1035 to i32
  br label %1037

1037:                                             ; preds = %1032, %1029
  %1038 = phi i32 [ %1036, %1032 ], [ %428, %1029 ]
  %1039 = shl i32 %1038, 1
  br label %__block_stub_0.10.exit

1040:                                             ; preds = %Handler_0x1d90.exit.i26
  %1041 = and i32 %1012, 15
  %1042 = trunc nuw nsw i32 %1041 to i8
  switch i8 %1042, label %1045 [
    i8 0, label %__block_stub_0.10.exit
    i8 1, label %1043
  ]

1043:                                             ; preds = %1040
  %1044 = lshr i32 %428, 1
  br label %__block_stub_0.10.exit

1045:                                             ; preds = %1040
  %1046 = add nsw i32 %1041, -1
  %1047 = zext nneg i32 %1046 to i64
  %1048 = lshr i64 %585, %1047
  %1049 = lshr i64 %1048, 1
  %1050 = trunc nuw nsw i64 %1049 to i32
  br label %__block_stub_0.10.exit

1051:                                             ; preds = %Handler_0x1d90.exit.i26
  unreachable

__block_stub_0.10.exit:                           ; preds = %1016, %1018, %1020, %1022, %1024, %1026, %1029, %1037, %1040, %1043, %1045
  %1052 = phi i32 [ %1044, %1043 ], [ %1017, %1016 ], [ %1019, %1018 ], [ %1021, %1020 ], [ %1023, %1022 ], [ %1025, %1024 ], [ %1028, %1026 ], [ %428, %1029 ], [ %1039, %1037 ], [ %428, %1040 ], [ %1050, %1045 ]
  %1053 = load i32, ptr %407, align 1
  %1054 = lshr i32 %1053, 15
  %1055 = trunc i32 %1054 to i8
  %1056 = and i8 %1055, 1
  %1057 = lshr i32 %1053, 16
  %1058 = trunc i32 %1057 to i8
  %1059 = and i8 %1058, 1
  store i16 %1005, ptr %406, align 1, !alias.scope !3000
  %1060 = load i16, ptr %435, align 1, !alias.scope !3003
  %1061 = zext i16 %1060 to i32
  store i32 %1061, ptr %10, align 1, !alias.scope !3006
  %1062 = zext i32 %1003 to i64
  switch i64 %440, label %1098 [
    i64 0, label %1063
    i64 1, label %1065
    i64 2, label %1067
    i64 3, label %1069
    i64 4, label %1071
    i64 5, label %1073
    i64 6, label %1076
    i64 7, label %1087
  ]

1063:                                             ; preds = %__block_stub_0.10.exit
  %1064 = add i32 %1003, %433
  br label %Handler_0x1d90.exit.i30

1065:                                             ; preds = %__block_stub_0.10.exit
  %1066 = sub i32 %1003, %433
  br label %Handler_0x1d90.exit.i30

1067:                                             ; preds = %__block_stub_0.10.exit
  %1068 = and i32 %1003, %433
  br label %Handler_0x1d90.exit.i30

1069:                                             ; preds = %__block_stub_0.10.exit
  %1070 = or i32 %1003, %433
  br label %Handler_0x1d90.exit.i30

1071:                                             ; preds = %__block_stub_0.10.exit
  %1072 = xor i32 %1003, %433
  br label %Handler_0x1d90.exit.i30

1073:                                             ; preds = %__block_stub_0.10.exit
  %1074 = and i32 %1003, 65535
  %1075 = xor i32 %1074, 65535
  br label %Handler_0x1d90.exit.i30

1076:                                             ; preds = %__block_stub_0.10.exit
  %1077 = and i32 %433, 15
  %1078 = trunc nuw nsw i32 %1077 to i8
  switch i8 %1078, label %1079 [
    i8 0, label %Handler_0x1d90.exit.i30
    i8 1, label %1084
  ]

1079:                                             ; preds = %1076
  %1080 = add nsw i32 %1077, -1
  %1081 = zext nneg i32 %1080 to i64
  %1082 = shl nuw nsw i64 %1062, %1081
  %1083 = trunc i64 %1082 to i32
  br label %1084

1084:                                             ; preds = %1079, %1076
  %1085 = phi i32 [ %1083, %1079 ], [ %1003, %1076 ]
  %1086 = shl i32 %1085, 1
  br label %Handler_0x1d90.exit.i30

1087:                                             ; preds = %__block_stub_0.10.exit
  %1088 = and i32 %433, 15
  %1089 = trunc nuw nsw i32 %1088 to i8
  switch i8 %1089, label %1092 [
    i8 0, label %Handler_0x1d90.exit.i30
    i8 1, label %1090
  ]

1090:                                             ; preds = %1087
  %1091 = lshr i32 %1003, 1
  br label %Handler_0x1d90.exit.i30

1092:                                             ; preds = %1087
  %1093 = add nsw i32 %1088, -1
  %1094 = zext nneg i32 %1093 to i64
  %1095 = lshr i64 %1062, %1094
  %1096 = lshr i64 %1095, 1
  %1097 = trunc nuw nsw i64 %1096 to i32
  br label %Handler_0x1d90.exit.i30

1098:                                             ; preds = %__block_stub_0.10.exit
  unreachable

Handler_0x1d90.exit.i30:                          ; preds = %1063, %1065, %1067, %1069, %1071, %1073, %1076, %1084, %1087, %1090, %1092
  %1099 = phi i32 [ %1091, %1090 ], [ %1064, %1063 ], [ %1066, %1065 ], [ %1068, %1067 ], [ %1070, %1069 ], [ %1072, %1071 ], [ %1075, %1073 ], [ %1003, %1076 ], [ %1086, %1084 ], [ %1003, %1087 ], [ %1097, %1092 ]
  store i32 %1099, ptr %14, align 1, !alias.scope !3009
  store i32 %60, ptr %58, align 1, !alias.scope !3012
  %1100 = load i64, ptr %66, align 1, !alias.scope !3015
  %1101 = load i32, ptr %68, align 1, !alias.scope !3018
  %1102 = trunc i32 %1101 to i16
  %1103 = getelementptr inbounds nuw i8, ptr %4, i64 %1100
  store i16 %1102, ptr %1103, align 1, !alias.scope !3021
  store i32 0, ptr %72, align 1, !alias.scope !3024
  store i32 %1004, ptr %127, align 1, !alias.scope !3027
  store i32 0, ptr %128, align 1, !alias.scope !3030
  store i32 %727, ptr %409, align 1, !alias.scope !3033
  store i32 %1011, ptr %129, align 1, !alias.scope !3036
  %1104 = zext i32 %1052 to i64
  %1105 = load i64, ptr %410, align 1, !alias.scope !3039
  %1106 = add i64 %1105, -6368
  %1107 = tail call i64 @llvm.fshl.i64(i64 %1106, i64 %1106, i64 60)
  switch i64 %1107, label %1143 [
    i64 0, label %1108
    i64 1, label %1110
    i64 2, label %1112
    i64 3, label %1114
    i64 4, label %1116
    i64 5, label %1118
    i64 6, label %1121
    i64 7, label %1132
  ]

1108:                                             ; preds = %Handler_0x1d90.exit.i30
  %1109 = add i32 %1052, %1012
  br label %__block_stub_0.16.exit

1110:                                             ; preds = %Handler_0x1d90.exit.i30
  %1111 = sub i32 %1052, %1012
  br label %__block_stub_0.16.exit

1112:                                             ; preds = %Handler_0x1d90.exit.i30
  %1113 = and i32 %1052, %1012
  br label %__block_stub_0.16.exit

1114:                                             ; preds = %Handler_0x1d90.exit.i30
  %1115 = or i32 %1052, %1012
  br label %__block_stub_0.16.exit

1116:                                             ; preds = %Handler_0x1d90.exit.i30
  %1117 = xor i32 %1052, %1012
  br label %__block_stub_0.16.exit

1118:                                             ; preds = %Handler_0x1d90.exit.i30
  %1119 = and i32 %1052, 65535
  %1120 = xor i32 %1119, 65535
  br label %__block_stub_0.16.exit

1121:                                             ; preds = %Handler_0x1d90.exit.i30
  %1122 = and i32 %1012, 15
  %1123 = trunc nuw nsw i32 %1122 to i8
  switch i8 %1123, label %1124 [
    i8 0, label %__block_stub_0.16.exit
    i8 1, label %1129
  ]

1124:                                             ; preds = %1121
  %1125 = add nsw i32 %1122, -1
  %1126 = zext nneg i32 %1125 to i64
  %1127 = shl nuw nsw i64 %1104, %1126
  %1128 = trunc i64 %1127 to i32
  br label %1129

1129:                                             ; preds = %1124, %1121
  %1130 = phi i32 [ %1128, %1124 ], [ %1052, %1121 ]
  %1131 = shl i32 %1130, 1
  br label %__block_stub_0.16.exit

1132:                                             ; preds = %Handler_0x1d90.exit.i30
  %1133 = and i32 %1012, 15
  %1134 = trunc nuw nsw i32 %1133 to i8
  switch i8 %1134, label %1137 [
    i8 0, label %__block_stub_0.16.exit
    i8 1, label %1135
  ]

1135:                                             ; preds = %1132
  %1136 = lshr i32 %1052, 1
  br label %__block_stub_0.16.exit

1137:                                             ; preds = %1132
  %1138 = add nsw i32 %1133, -1
  %1139 = zext nneg i32 %1138 to i64
  %1140 = lshr i64 %1104, %1139
  %1141 = lshr i64 %1140, 1
  %1142 = trunc nuw nsw i64 %1141 to i32
  br label %__block_stub_0.16.exit

1143:                                             ; preds = %Handler_0x1d90.exit.i30
  unreachable

__block_stub_0.16.exit:                           ; preds = %1108, %1110, %1112, %1114, %1116, %1118, %1121, %1129, %1132, %1135, %1137
  %1144 = phi i32 [ %1136, %1135 ], [ %1109, %1108 ], [ %1111, %1110 ], [ %1113, %1112 ], [ %1115, %1114 ], [ %1117, %1116 ], [ %1120, %1118 ], [ %1052, %1121 ], [ %1131, %1129 ], [ %1052, %1132 ], [ %1142, %1137 ]
  store i32 %1144, ptr %134, align 1, !alias.scope !3042
  %1145 = and i32 %1053, 65535
  %1146 = icmp eq i32 %1145, 0
  %1147 = zext i1 %1146 to i8
  store i8 %1147, ptr %333, align 1, !alias.scope !3045
  store i8 %1056, ptr %338, align 1, !alias.scope !3048
  store i8 %1059, ptr %408, align 1, !alias.scope !3051
  store i32 %75, ptr %73, align 1, !alias.scope !3054
  store i16 %1005, ptr %342, align 1, !alias.scope !3057
  store i16 12, ptr %0, align 2, !alias.scope !2583
  store i16 8, ptr %1, align 2, !alias.scope !2583
  store i16 7, ptr %2, align 2, !alias.scope !2583
  store i16 2, ptr %3, align 2, !alias.scope !2583
  store i16 90, ptr %4, align 2, !alias.scope !2583
  %1148 = load i64, ptr %5, align 1, !alias.scope !3060
  %1149 = getelementptr inbounds nuw i8, ptr %4, i64 %1148
  %1150 = load i16, ptr %1149, align 1, !alias.scope !3063
  %1151 = zext i16 %1150 to i32
  store i32 %1151, ptr %10, align 1, !alias.scope !3066
  store i32 2, ptr %11, align 1, !alias.scope !3069
  %1152 = load i32, ptr %12, align 1, !alias.scope !3072
  %1153 = zext i32 %1099 to i64
  %1154 = load i64, ptr %17, align 1, !alias.scope !3075
  %1155 = add i64 %1154, -6368
  %1156 = tail call i64 @llvm.fshl.i64(i64 %1155, i64 %1155, i64 60)
  switch i64 %1156, label %1192 [
    i64 0, label %1157
    i64 1, label %1159
    i64 2, label %1161
    i64 3, label %1163
    i64 4, label %1165
    i64 5, label %1167
    i64 6, label %1170
    i64 7, label %1181
  ]

1157:                                             ; preds = %__block_stub_0.16.exit
  %1158 = add i32 %1152, %1099
  br label %Handler_0x1a30.exit.i33

1159:                                             ; preds = %__block_stub_0.16.exit
  %1160 = sub i32 %1099, %1152
  br label %Handler_0x1a30.exit.i33

1161:                                             ; preds = %__block_stub_0.16.exit
  %1162 = and i32 %1152, %1099
  br label %Handler_0x1a30.exit.i33

1163:                                             ; preds = %__block_stub_0.16.exit
  %1164 = or i32 %1152, %1099
  br label %Handler_0x1a30.exit.i33

1165:                                             ; preds = %__block_stub_0.16.exit
  %1166 = xor i32 %1152, %1099
  br label %Handler_0x1a30.exit.i33

1167:                                             ; preds = %__block_stub_0.16.exit
  %1168 = and i32 %1099, 65535
  %1169 = xor i32 %1168, 65535
  br label %Handler_0x1a30.exit.i33

1170:                                             ; preds = %__block_stub_0.16.exit
  %1171 = and i32 %1152, 15
  %1172 = trunc nuw nsw i32 %1171 to i8
  switch i8 %1172, label %1173 [
    i8 0, label %Handler_0x1a30.exit.i33
    i8 1, label %1178
  ]

1173:                                             ; preds = %1170
  %1174 = add nsw i32 %1171, -1
  %1175 = zext nneg i32 %1174 to i64
  %1176 = shl nuw nsw i64 %1153, %1175
  %1177 = trunc i64 %1176 to i32
  br label %1178

1178:                                             ; preds = %1173, %1170
  %1179 = phi i32 [ %1177, %1173 ], [ %1099, %1170 ]
  %1180 = shl i32 %1179, 1
  br label %Handler_0x1a30.exit.i33

1181:                                             ; preds = %__block_stub_0.16.exit
  %1182 = and i32 %1152, 15
  %1183 = trunc nuw nsw i32 %1182 to i8
  switch i8 %1183, label %1186 [
    i8 0, label %Handler_0x1a30.exit.i33
    i8 1, label %1184
  ]

1184:                                             ; preds = %1181
  %1185 = lshr i32 %1099, 1
  br label %Handler_0x1a30.exit.i33

1186:                                             ; preds = %1181
  %1187 = add nsw i32 %1182, -1
  %1188 = zext nneg i32 %1187 to i64
  %1189 = lshr i64 %1153, %1188
  %1190 = lshr i64 %1189, 1
  %1191 = trunc nuw nsw i64 %1190 to i32
  br label %Handler_0x1a30.exit.i33

1192:                                             ; preds = %__block_stub_0.16.exit
  unreachable

Handler_0x1a30.exit.i33:                          ; preds = %1186, %1184, %1181, %1178, %1170, %1167, %1165, %1163, %1161, %1159, %1157
  %1193 = phi i32 [ %1185, %1184 ], [ %1158, %1157 ], [ %1160, %1159 ], [ %1162, %1161 ], [ %1164, %1163 ], [ %1166, %1165 ], [ %1169, %1167 ], [ %1099, %1170 ], [ %1180, %1178 ], [ %1099, %1181 ], [ %1191, %1186 ]
  store i32 %1193, ptr %14, align 1, !alias.scope !3078
  store i32 %60, ptr %58, align 1, !alias.scope !3081
  %1194 = load i32, ptr %61, align 1, !alias.scope !3084
  %1195 = load i32, ptr %63, align 1, !alias.scope !3087
  %1196 = icmp ugt i32 %1194, %1195
  br i1 %1196, label %inst_0x1dba.i.i35, label %__block_stub_0.14.exit

inst_0x1dba.i.i35:                                ; preds = %Handler_0x1a30.exit.i33
  tail call void @exit(i32 1) #15, !noalias !3090
  unreachable

__block_stub_0.14.exit:                           ; preds = %Handler_0x1a30.exit.i33
  %1197 = load i64, ptr %66, align 1, !alias.scope !3093
  %1198 = load i32, ptr %68, align 1, !alias.scope !3096
  %1199 = trunc i32 %1198 to i16
  %1200 = getelementptr inbounds nuw i8, ptr %4, i64 %1197
  store i16 %1199, ptr %1200, align 1, !alias.scope !3099
  %1201 = load i16, ptr %1149, align 1, !alias.scope !3102
  %1202 = zext i16 %1201 to i32
  store i32 %1202, ptr %10, align 1, !alias.scope !3105
  store i32 3, ptr %11, align 1, !alias.scope !3108
  %1203 = zext i32 %1193 to i64
  switch i64 %1156, label %1239 [
    i64 0, label %1204
    i64 1, label %1206
    i64 2, label %1208
    i64 3, label %1210
    i64 4, label %1212
    i64 5, label %1214
    i64 6, label %1217
    i64 7, label %1228
  ]

1204:                                             ; preds = %__block_stub_0.14.exit
  %1205 = add i32 %1193, %1152
  br label %Handler_0x1d90.exit.i37

1206:                                             ; preds = %__block_stub_0.14.exit
  %1207 = sub i32 %1193, %1152
  br label %Handler_0x1d90.exit.i37

1208:                                             ; preds = %__block_stub_0.14.exit
  %1209 = and i32 %1193, %1152
  br label %Handler_0x1d90.exit.i37

1210:                                             ; preds = %__block_stub_0.14.exit
  %1211 = or i32 %1193, %1152
  br label %Handler_0x1d90.exit.i37

1212:                                             ; preds = %__block_stub_0.14.exit
  %1213 = xor i32 %1193, %1152
  br label %Handler_0x1d90.exit.i37

1214:                                             ; preds = %__block_stub_0.14.exit
  %1215 = and i32 %1193, 65535
  %1216 = xor i32 %1215, 65535
  br label %Handler_0x1d90.exit.i37

1217:                                             ; preds = %__block_stub_0.14.exit
  %1218 = and i32 %1152, 15
  %1219 = trunc nuw nsw i32 %1218 to i8
  switch i8 %1219, label %1220 [
    i8 0, label %Handler_0x1d90.exit.i37
    i8 1, label %1225
  ]

1220:                                             ; preds = %1217
  %1221 = add nsw i32 %1218, -1
  %1222 = zext nneg i32 %1221 to i64
  %1223 = shl nuw nsw i64 %1203, %1222
  %1224 = trunc i64 %1223 to i32
  br label %1225

1225:                                             ; preds = %1220, %1217
  %1226 = phi i32 [ %1224, %1220 ], [ %1193, %1217 ]
  %1227 = shl i32 %1226, 1
  br label %Handler_0x1d90.exit.i37

1228:                                             ; preds = %__block_stub_0.14.exit
  %1229 = and i32 %1152, 15
  %1230 = trunc nuw nsw i32 %1229 to i8
  switch i8 %1230, label %1233 [
    i8 0, label %Handler_0x1d90.exit.i37
    i8 1, label %1231
  ]

1231:                                             ; preds = %1228
  %1232 = lshr i32 %1193, 1
  br label %Handler_0x1d90.exit.i37

1233:                                             ; preds = %1228
  %1234 = add nsw i32 %1229, -1
  %1235 = zext nneg i32 %1234 to i64
  %1236 = lshr i64 %1203, %1235
  %1237 = lshr i64 %1236, 1
  %1238 = trunc nuw nsw i64 %1237 to i32
  br label %Handler_0x1d90.exit.i37

1239:                                             ; preds = %__block_stub_0.14.exit
  unreachable

Handler_0x1d90.exit.i37:                          ; preds = %1204, %1206, %1208, %1210, %1212, %1214, %1217, %1225, %1228, %1231, %1233
  %1240 = phi i32 [ %1232, %1231 ], [ %1205, %1204 ], [ %1207, %1206 ], [ %1209, %1208 ], [ %1211, %1210 ], [ %1213, %1212 ], [ %1216, %1214 ], [ %1193, %1217 ], [ %1227, %1225 ], [ %1193, %1228 ], [ %1238, %1233 ]
  %1241 = load i64, ptr %66, align 1, !alias.scope !3111
  %1242 = load i32, ptr %68, align 1, !alias.scope !3114
  %1243 = trunc i32 %1242 to i16
  %1244 = getelementptr inbounds nuw i8, ptr %4, i64 %1241
  store i16 %1243, ptr %1244, align 1, !alias.scope !3117
  store i32 %727, ptr %127, align 1, !alias.scope !3120
  %1245 = zext i32 %1144 to i64
  switch i64 %588, label %1281 [
    i64 0, label %1246
    i64 1, label %1248
    i64 2, label %1250
    i64 3, label %1252
    i64 4, label %1254
    i64 5, label %1256
    i64 6, label %1259
    i64 7, label %1270
  ]

1246:                                             ; preds = %Handler_0x1d90.exit.i37
  %1247 = add i32 %1144, %1012
  br label %__block_stub_0.23.exit

1248:                                             ; preds = %Handler_0x1d90.exit.i37
  %1249 = sub i32 %1144, %1012
  br label %__block_stub_0.23.exit

1250:                                             ; preds = %Handler_0x1d90.exit.i37
  %1251 = and i32 %1144, %1012
  br label %__block_stub_0.23.exit

1252:                                             ; preds = %Handler_0x1d90.exit.i37
  %1253 = or i32 %1144, %1012
  br label %__block_stub_0.23.exit

1254:                                             ; preds = %Handler_0x1d90.exit.i37
  %1255 = xor i32 %1144, %1012
  br label %__block_stub_0.23.exit

1256:                                             ; preds = %Handler_0x1d90.exit.i37
  %1257 = and i32 %1144, 65535
  %1258 = xor i32 %1257, 65535
  br label %__block_stub_0.23.exit

1259:                                             ; preds = %Handler_0x1d90.exit.i37
  %1260 = and i32 %1012, 15
  %1261 = trunc nuw nsw i32 %1260 to i8
  switch i8 %1261, label %1262 [
    i8 0, label %__block_stub_0.23.exit
    i8 1, label %1267
  ]

1262:                                             ; preds = %1259
  %1263 = add nsw i32 %1260, -1
  %1264 = zext nneg i32 %1263 to i64
  %1265 = shl nuw nsw i64 %1245, %1264
  %1266 = trunc i64 %1265 to i32
  br label %1267

1267:                                             ; preds = %1262, %1259
  %1268 = phi i32 [ %1266, %1262 ], [ %1144, %1259 ]
  %1269 = shl i32 %1268, 1
  br label %__block_stub_0.23.exit

1270:                                             ; preds = %Handler_0x1d90.exit.i37
  %1271 = and i32 %1012, 15
  %1272 = trunc nuw nsw i32 %1271 to i8
  switch i8 %1272, label %1275 [
    i8 0, label %__block_stub_0.23.exit
    i8 1, label %1273
  ]

1273:                                             ; preds = %1270
  %1274 = lshr i32 %1144, 1
  br label %__block_stub_0.23.exit

1275:                                             ; preds = %1270
  %1276 = add nsw i32 %1271, -1
  %1277 = zext nneg i32 %1276 to i64
  %1278 = lshr i64 %1245, %1277
  %1279 = lshr i64 %1278, 1
  %1280 = trunc nuw nsw i64 %1279 to i32
  br label %__block_stub_0.23.exit

1281:                                             ; preds = %Handler_0x1d90.exit.i37
  unreachable

__block_stub_0.23.exit:                           ; preds = %1246, %1248, %1250, %1252, %1254, %1256, %1259, %1267, %1270, %1273, %1275
  %1282 = phi i32 [ %1274, %1273 ], [ %1247, %1246 ], [ %1249, %1248 ], [ %1251, %1250 ], [ %1253, %1252 ], [ %1255, %1254 ], [ %1258, %1256 ], [ %1144, %1259 ], [ %1269, %1267 ], [ %1144, %1270 ], [ %1280, %1275 ]
  store i32 %75, ptr %73, align 1, !alias.scope !3123
  store i16 %1005, ptr %406, align 1, !alias.scope !3126
  %1283 = load i16, ptr %1149, align 1, !alias.scope !3129
  %1284 = zext i16 %1283 to i32
  store i32 %1284, ptr %10, align 1, !alias.scope !3132
  %1285 = zext i32 %1240 to i64
  switch i64 %1156, label %1321 [
    i64 0, label %1286
    i64 1, label %1288
    i64 2, label %1290
    i64 3, label %1292
    i64 4, label %1294
    i64 5, label %1296
    i64 6, label %1299
    i64 7, label %1310
  ]

1286:                                             ; preds = %__block_stub_0.23.exit
  %1287 = add i32 %1240, %1152
  br label %Handler_0x1d90.exit.i41

1288:                                             ; preds = %__block_stub_0.23.exit
  %1289 = sub i32 %1240, %1152
  br label %Handler_0x1d90.exit.i41

1290:                                             ; preds = %__block_stub_0.23.exit
  %1291 = and i32 %1240, %1152
  br label %Handler_0x1d90.exit.i41

1292:                                             ; preds = %__block_stub_0.23.exit
  %1293 = or i32 %1240, %1152
  br label %Handler_0x1d90.exit.i41

1294:                                             ; preds = %__block_stub_0.23.exit
  %1295 = xor i32 %1240, %1152
  br label %Handler_0x1d90.exit.i41

1296:                                             ; preds = %__block_stub_0.23.exit
  %1297 = and i32 %1240, 65535
  %1298 = xor i32 %1297, 65535
  br label %Handler_0x1d90.exit.i41

1299:                                             ; preds = %__block_stub_0.23.exit
  %1300 = and i32 %1152, 15
  %1301 = trunc nuw nsw i32 %1300 to i8
  switch i8 %1301, label %1302 [
    i8 0, label %Handler_0x1d90.exit.i41
    i8 1, label %1307
  ]

1302:                                             ; preds = %1299
  %1303 = add nsw i32 %1300, -1
  %1304 = zext nneg i32 %1303 to i64
  %1305 = shl nuw nsw i64 %1285, %1304
  %1306 = trunc i64 %1305 to i32
  br label %1307

1307:                                             ; preds = %1302, %1299
  %1308 = phi i32 [ %1306, %1302 ], [ %1240, %1299 ]
  %1309 = shl i32 %1308, 1
  br label %Handler_0x1d90.exit.i41

1310:                                             ; preds = %__block_stub_0.23.exit
  %1311 = and i32 %1152, 15
  %1312 = trunc nuw nsw i32 %1311 to i8
  switch i8 %1312, label %1315 [
    i8 0, label %Handler_0x1d90.exit.i41
    i8 1, label %1313
  ]

1313:                                             ; preds = %1310
  %1314 = lshr i32 %1240, 1
  br label %Handler_0x1d90.exit.i41

1315:                                             ; preds = %1310
  %1316 = add nsw i32 %1311, -1
  %1317 = zext nneg i32 %1316 to i64
  %1318 = lshr i64 %1285, %1317
  %1319 = lshr i64 %1318, 1
  %1320 = trunc nuw nsw i64 %1319 to i32
  br label %Handler_0x1d90.exit.i41

1321:                                             ; preds = %__block_stub_0.23.exit
  unreachable

Handler_0x1d90.exit.i41:                          ; preds = %1286, %1288, %1290, %1292, %1294, %1296, %1299, %1307, %1310, %1313, %1315
  %1322 = phi i32 [ %1314, %1313 ], [ %1287, %1286 ], [ %1289, %1288 ], [ %1291, %1290 ], [ %1293, %1292 ], [ %1295, %1294 ], [ %1298, %1296 ], [ %1240, %1299 ], [ %1309, %1307 ], [ %1240, %1310 ], [ %1320, %1315 ]
  %1323 = load i64, ptr %66, align 1, !alias.scope !3135
  %1324 = load i32, ptr %68, align 1, !alias.scope !3138
  %1325 = trunc i32 %1324 to i16
  %1326 = getelementptr inbounds nuw i8, ptr %4, i64 %1323
  store i16 %1325, ptr %1326, align 1, !alias.scope !3141
  store i32 0, ptr %72, align 1, !alias.scope !3144
  store i32 0, ptr %128, align 1, !alias.scope !3147
  store i32 %727, ptr %409, align 1, !alias.scope !3150
  store i32 %1011, ptr %129, align 1, !alias.scope !3153
  %1327 = zext i32 %1282 to i64
  switch i64 %1107, label %1363 [
    i64 0, label %1328
    i64 1, label %1330
    i64 2, label %1332
    i64 3, label %1334
    i64 4, label %1336
    i64 5, label %1338
    i64 6, label %1341
    i64 7, label %1352
  ]

1328:                                             ; preds = %Handler_0x1d90.exit.i41
  %1329 = add i32 %1282, %1012
  br label %__block_stub_0.8.exit

1330:                                             ; preds = %Handler_0x1d90.exit.i41
  %1331 = sub i32 %1282, %1012
  br label %__block_stub_0.8.exit

1332:                                             ; preds = %Handler_0x1d90.exit.i41
  %1333 = and i32 %1282, %1012
  br label %__block_stub_0.8.exit

1334:                                             ; preds = %Handler_0x1d90.exit.i41
  %1335 = or i32 %1282, %1012
  br label %__block_stub_0.8.exit

1336:                                             ; preds = %Handler_0x1d90.exit.i41
  %1337 = xor i32 %1282, %1012
  br label %__block_stub_0.8.exit

1338:                                             ; preds = %Handler_0x1d90.exit.i41
  %1339 = and i32 %1282, 65535
  %1340 = xor i32 %1339, 65535
  br label %__block_stub_0.8.exit

1341:                                             ; preds = %Handler_0x1d90.exit.i41
  %1342 = and i32 %1012, 15
  %1343 = trunc nuw nsw i32 %1342 to i8
  switch i8 %1343, label %1344 [
    i8 0, label %__block_stub_0.8.exit
    i8 1, label %1349
  ]

1344:                                             ; preds = %1341
  %1345 = add nsw i32 %1342, -1
  %1346 = zext nneg i32 %1345 to i64
  %1347 = shl nuw nsw i64 %1327, %1346
  %1348 = trunc i64 %1347 to i32
  br label %1349

1349:                                             ; preds = %1344, %1341
  %1350 = phi i32 [ %1348, %1344 ], [ %1282, %1341 ]
  %1351 = shl i32 %1350, 1
  br label %__block_stub_0.8.exit

1352:                                             ; preds = %Handler_0x1d90.exit.i41
  %1353 = and i32 %1012, 15
  %1354 = trunc nuw nsw i32 %1353 to i8
  switch i8 %1354, label %1357 [
    i8 0, label %__block_stub_0.8.exit
    i8 1, label %1355
  ]

1355:                                             ; preds = %1352
  %1356 = lshr i32 %1282, 1
  br label %__block_stub_0.8.exit

1357:                                             ; preds = %1352
  %1358 = add nsw i32 %1353, -1
  %1359 = zext nneg i32 %1358 to i64
  %1360 = lshr i64 %1327, %1359
  %1361 = lshr i64 %1360, 1
  %1362 = trunc nuw nsw i64 %1361 to i32
  br label %__block_stub_0.8.exit

1363:                                             ; preds = %Handler_0x1d90.exit.i41
  unreachable

__block_stub_0.8.exit:                            ; preds = %1328, %1330, %1332, %1334, %1336, %1338, %1341, %1349, %1352, %1355, %1357
  %1364 = phi i32 [ %1356, %1355 ], [ %1329, %1328 ], [ %1331, %1330 ], [ %1333, %1332 ], [ %1335, %1334 ], [ %1337, %1336 ], [ %1340, %1338 ], [ %1282, %1341 ], [ %1351, %1349 ], [ %1282, %1352 ], [ %1362, %1357 ]
  store i32 %1364, ptr %134, align 1, !alias.scope !3156
  store i8 %1147, ptr %333, align 1, !alias.scope !3159
  store i8 %1056, ptr %338, align 1, !alias.scope !3162
  store i8 %1059, ptr %408, align 1, !alias.scope !3165
  store i16 %1005, ptr %342, align 1, !alias.scope !3168
  %1365 = load i16, ptr %1149, align 1, !alias.scope !3171
  %1366 = zext i16 %1365 to i32
  store i32 %1366, ptr %10, align 1, !alias.scope !3174
  %1367 = zext i32 %1322 to i64
  switch i64 %1156, label %1403 [
    i64 0, label %1368
    i64 1, label %1370
    i64 2, label %1372
    i64 3, label %1374
    i64 4, label %1376
    i64 5, label %1378
    i64 6, label %1381
    i64 7, label %1392
  ]

1368:                                             ; preds = %__block_stub_0.8.exit
  %1369 = add i32 %1322, %1152
  br label %__block_stub_0.7.exit

1370:                                             ; preds = %__block_stub_0.8.exit
  %1371 = sub i32 %1322, %1152
  br label %__block_stub_0.7.exit

1372:                                             ; preds = %__block_stub_0.8.exit
  %1373 = and i32 %1322, %1152
  br label %__block_stub_0.7.exit

1374:                                             ; preds = %__block_stub_0.8.exit
  %1375 = or i32 %1322, %1152
  br label %__block_stub_0.7.exit

1376:                                             ; preds = %__block_stub_0.8.exit
  %1377 = xor i32 %1322, %1152
  br label %__block_stub_0.7.exit

1378:                                             ; preds = %__block_stub_0.8.exit
  %1379 = and i32 %1322, 65535
  %1380 = xor i32 %1379, 65535
  br label %__block_stub_0.7.exit

1381:                                             ; preds = %__block_stub_0.8.exit
  %1382 = and i32 %1152, 15
  %1383 = trunc nuw nsw i32 %1382 to i8
  switch i8 %1383, label %1384 [
    i8 0, label %__block_stub_0.7.exit
    i8 1, label %1389
  ]

1384:                                             ; preds = %1381
  %1385 = add nsw i32 %1382, -1
  %1386 = zext nneg i32 %1385 to i64
  %1387 = shl nuw nsw i64 %1367, %1386
  %1388 = trunc i64 %1387 to i32
  br label %1389

1389:                                             ; preds = %1384, %1381
  %1390 = phi i32 [ %1388, %1384 ], [ %1322, %1381 ]
  %1391 = shl i32 %1390, 1
  br label %__block_stub_0.7.exit

1392:                                             ; preds = %__block_stub_0.8.exit
  %1393 = and i32 %1152, 15
  %1394 = trunc nuw nsw i32 %1393 to i8
  switch i8 %1394, label %1397 [
    i8 0, label %__block_stub_0.7.exit
    i8 1, label %1395
  ]

1395:                                             ; preds = %1392
  %1396 = lshr i32 %1322, 1
  br label %__block_stub_0.7.exit

1397:                                             ; preds = %1392
  %1398 = add nsw i32 %1393, -1
  %1399 = zext nneg i32 %1398 to i64
  %1400 = lshr i64 %1367, %1399
  %1401 = lshr i64 %1400, 1
  %1402 = trunc nuw nsw i64 %1401 to i32
  br label %__block_stub_0.7.exit

1403:                                             ; preds = %__block_stub_0.8.exit
  unreachable

__block_stub_0.7.exit:                            ; preds = %1368, %1370, %1372, %1374, %1376, %1378, %1381, %1389, %1392, %1395, %1397
  %1404 = phi i32 [ %1396, %1395 ], [ %1369, %1368 ], [ %1371, %1370 ], [ %1373, %1372 ], [ %1375, %1374 ], [ %1377, %1376 ], [ %1380, %1378 ], [ %1322, %1381 ], [ %1391, %1389 ], [ %1322, %1392 ], [ %1402, %1397 ]
  store i32 %1404, ptr %14, align 1, !alias.scope !3177
  store i32 %60, ptr %58, align 1, !alias.scope !3180
  %1405 = load i64, ptr %66, align 1, !alias.scope !3183
  %1406 = load i32, ptr %68, align 1, !alias.scope !3186
  %1407 = trunc i32 %1406 to i16
  %1408 = getelementptr inbounds nuw i8, ptr %4, i64 %1405
  store i16 %1407, ptr %1408, align 1, !alias.scope !3189
  store i16 12, ptr %0, align 2, !alias.scope !2583
  store i16 8, ptr %1, align 2, !alias.scope !2583
  store i16 8, ptr %2, align 2, !alias.scope !2583
  store i16 3, ptr %3, align 2, !alias.scope !2583
  store i16 99, ptr %4, align 2, !alias.scope !2583
  %1409 = load i16, ptr %1149, align 1, !alias.scope !3192
  %1410 = zext i16 %1409 to i32
  store i32 %1410, ptr %10, align 1, !alias.scope !3195
  %1411 = zext i32 %1404 to i64
  switch i64 %1156, label %1447 [
    i64 0, label %1412
    i64 1, label %1414
    i64 2, label %1416
    i64 3, label %1418
    i64 4, label %1420
    i64 5, label %1422
    i64 6, label %1425
    i64 7, label %1436
  ]

1412:                                             ; preds = %__block_stub_0.7.exit
  %1413 = add i32 %1404, %1152
  br label %Handler_0x1d90.exit.i48

1414:                                             ; preds = %__block_stub_0.7.exit
  %1415 = sub i32 %1404, %1152
  br label %Handler_0x1d90.exit.i48

1416:                                             ; preds = %__block_stub_0.7.exit
  %1417 = and i32 %1404, %1152
  br label %Handler_0x1d90.exit.i48

1418:                                             ; preds = %__block_stub_0.7.exit
  %1419 = or i32 %1404, %1152
  br label %Handler_0x1d90.exit.i48

1420:                                             ; preds = %__block_stub_0.7.exit
  %1421 = xor i32 %1404, %1152
  br label %Handler_0x1d90.exit.i48

1422:                                             ; preds = %__block_stub_0.7.exit
  %1423 = and i32 %1404, 65535
  %1424 = xor i32 %1423, 65535
  br label %Handler_0x1d90.exit.i48

1425:                                             ; preds = %__block_stub_0.7.exit
  %1426 = and i32 %1152, 15
  %1427 = trunc nuw nsw i32 %1426 to i8
  switch i8 %1427, label %1428 [
    i8 0, label %Handler_0x1d90.exit.i48
    i8 1, label %1433
  ]

1428:                                             ; preds = %1425
  %1429 = add nsw i32 %1426, -1
  %1430 = zext nneg i32 %1429 to i64
  %1431 = shl nuw nsw i64 %1411, %1430
  %1432 = trunc i64 %1431 to i32
  br label %1433

1433:                                             ; preds = %1428, %1425
  %1434 = phi i32 [ %1432, %1428 ], [ %1404, %1425 ]
  %1435 = shl i32 %1434, 1
  br label %Handler_0x1d90.exit.i48

1436:                                             ; preds = %__block_stub_0.7.exit
  %1437 = and i32 %1152, 15
  %1438 = trunc nuw nsw i32 %1437 to i8
  switch i8 %1438, label %1441 [
    i8 0, label %Handler_0x1d90.exit.i48
    i8 1, label %1439
  ]

1439:                                             ; preds = %1436
  %1440 = lshr i32 %1404, 1
  br label %Handler_0x1d90.exit.i48

1441:                                             ; preds = %1436
  %1442 = add nsw i32 %1437, -1
  %1443 = zext nneg i32 %1442 to i64
  %1444 = lshr i64 %1411, %1443
  %1445 = lshr i64 %1444, 1
  %1446 = trunc nuw nsw i64 %1445 to i32
  br label %Handler_0x1d90.exit.i48

1447:                                             ; preds = %__block_stub_0.7.exit
  unreachable

Handler_0x1d90.exit.i48:                          ; preds = %1412, %1414, %1416, %1418, %1420, %1422, %1425, %1433, %1436, %1439, %1441
  %1448 = phi i32 [ %1440, %1439 ], [ %1413, %1412 ], [ %1415, %1414 ], [ %1417, %1416 ], [ %1419, %1418 ], [ %1421, %1420 ], [ %1424, %1422 ], [ %1404, %1425 ], [ %1435, %1433 ], [ %1404, %1436 ], [ %1446, %1441 ]
  %1449 = load i64, ptr %66, align 1, !alias.scope !3198
  %1450 = load i32, ptr %68, align 1, !alias.scope !3201
  %1451 = trunc i32 %1450 to i16
  %1452 = getelementptr inbounds nuw i8, ptr %4, i64 %1449
  store i16 %1451, ptr %1452, align 1, !alias.scope !3204
  %1453 = zext i32 %1364 to i64
  switch i64 %1015, label %1489 [
    i64 0, label %1454
    i64 1, label %1456
    i64 2, label %1458
    i64 3, label %1460
    i64 4, label %1462
    i64 5, label %1464
    i64 6, label %1467
    i64 7, label %1478
  ]

1454:                                             ; preds = %Handler_0x1d90.exit.i48
  %1455 = add i32 %1364, %1012
  br label %__block_stub_0.6.exit

1456:                                             ; preds = %Handler_0x1d90.exit.i48
  %1457 = sub i32 %1364, %1012
  br label %__block_stub_0.6.exit

1458:                                             ; preds = %Handler_0x1d90.exit.i48
  %1459 = and i32 %1364, %1012
  br label %__block_stub_0.6.exit

1460:                                             ; preds = %Handler_0x1d90.exit.i48
  %1461 = or i32 %1364, %1012
  br label %__block_stub_0.6.exit

1462:                                             ; preds = %Handler_0x1d90.exit.i48
  %1463 = xor i32 %1364, %1012
  br label %__block_stub_0.6.exit

1464:                                             ; preds = %Handler_0x1d90.exit.i48
  %1465 = and i32 %1364, 65535
  %1466 = xor i32 %1465, 65535
  br label %__block_stub_0.6.exit

1467:                                             ; preds = %Handler_0x1d90.exit.i48
  %1468 = and i32 %1012, 15
  %1469 = trunc nuw nsw i32 %1468 to i8
  switch i8 %1469, label %1470 [
    i8 0, label %__block_stub_0.6.exit
    i8 1, label %1475
  ]

1470:                                             ; preds = %1467
  %1471 = add nsw i32 %1468, -1
  %1472 = zext nneg i32 %1471 to i64
  %1473 = shl nuw nsw i64 %1453, %1472
  %1474 = trunc i64 %1473 to i32
  br label %1475

1475:                                             ; preds = %1470, %1467
  %1476 = phi i32 [ %1474, %1470 ], [ %1364, %1467 ]
  %1477 = shl i32 %1476, 1
  br label %__block_stub_0.6.exit

1478:                                             ; preds = %Handler_0x1d90.exit.i48
  %1479 = and i32 %1012, 15
  %1480 = trunc nuw nsw i32 %1479 to i8
  switch i8 %1480, label %1483 [
    i8 0, label %__block_stub_0.6.exit
    i8 1, label %1481
  ]

1481:                                             ; preds = %1478
  %1482 = lshr i32 %1364, 1
  br label %__block_stub_0.6.exit

1483:                                             ; preds = %1478
  %1484 = add nsw i32 %1479, -1
  %1485 = zext nneg i32 %1484 to i64
  %1486 = lshr i64 %1453, %1485
  %1487 = lshr i64 %1486, 1
  %1488 = trunc nuw nsw i64 %1487 to i32
  br label %__block_stub_0.6.exit

1489:                                             ; preds = %Handler_0x1d90.exit.i48
  unreachable

__block_stub_0.6.exit:                            ; preds = %1454, %1456, %1458, %1460, %1462, %1464, %1467, %1475, %1478, %1481, %1483
  %1490 = phi i32 [ %1482, %1481 ], [ %1455, %1454 ], [ %1457, %1456 ], [ %1459, %1458 ], [ %1461, %1460 ], [ %1463, %1462 ], [ %1466, %1464 ], [ %1364, %1467 ], [ %1477, %1475 ], [ %1364, %1478 ], [ %1488, %1483 ]
  store i16 %1005, ptr %406, align 1, !alias.scope !3207
  %1491 = load i16, ptr %1149, align 1, !alias.scope !3210
  %1492 = zext i16 %1491 to i32
  store i32 %1492, ptr %10, align 1, !alias.scope !3213
  %1493 = zext i32 %1448 to i64
  switch i64 %1156, label %1529 [
    i64 0, label %1494
    i64 1, label %1496
    i64 2, label %1498
    i64 3, label %1500
    i64 4, label %1502
    i64 5, label %1504
    i64 6, label %1507
    i64 7, label %1518
  ]

1494:                                             ; preds = %__block_stub_0.6.exit
  %1495 = add i32 %1448, %1152
  br label %Handler_0x1d90.exit.i52

1496:                                             ; preds = %__block_stub_0.6.exit
  %1497 = sub i32 %1448, %1152
  br label %Handler_0x1d90.exit.i52

1498:                                             ; preds = %__block_stub_0.6.exit
  %1499 = and i32 %1448, %1152
  br label %Handler_0x1d90.exit.i52

1500:                                             ; preds = %__block_stub_0.6.exit
  %1501 = or i32 %1448, %1152
  br label %Handler_0x1d90.exit.i52

1502:                                             ; preds = %__block_stub_0.6.exit
  %1503 = xor i32 %1448, %1152
  br label %Handler_0x1d90.exit.i52

1504:                                             ; preds = %__block_stub_0.6.exit
  %1505 = and i32 %1448, 65535
  %1506 = xor i32 %1505, 65535
  br label %Handler_0x1d90.exit.i52

1507:                                             ; preds = %__block_stub_0.6.exit
  %1508 = and i32 %1152, 15
  %1509 = trunc nuw nsw i32 %1508 to i8
  switch i8 %1509, label %1510 [
    i8 0, label %Handler_0x1d90.exit.i52
    i8 1, label %1515
  ]

1510:                                             ; preds = %1507
  %1511 = add nsw i32 %1508, -1
  %1512 = zext nneg i32 %1511 to i64
  %1513 = shl nuw nsw i64 %1493, %1512
  %1514 = trunc i64 %1513 to i32
  br label %1515

1515:                                             ; preds = %1510, %1507
  %1516 = phi i32 [ %1514, %1510 ], [ %1448, %1507 ]
  %1517 = shl i32 %1516, 1
  br label %Handler_0x1d90.exit.i52

1518:                                             ; preds = %__block_stub_0.6.exit
  %1519 = and i32 %1152, 15
  %1520 = trunc nuw nsw i32 %1519 to i8
  switch i8 %1520, label %1523 [
    i8 0, label %Handler_0x1d90.exit.i52
    i8 1, label %1521
  ]

1521:                                             ; preds = %1518
  %1522 = lshr i32 %1448, 1
  br label %Handler_0x1d90.exit.i52

1523:                                             ; preds = %1518
  %1524 = add nsw i32 %1519, -1
  %1525 = zext nneg i32 %1524 to i64
  %1526 = lshr i64 %1493, %1525
  %1527 = lshr i64 %1526, 1
  %1528 = trunc nuw nsw i64 %1527 to i32
  br label %Handler_0x1d90.exit.i52

1529:                                             ; preds = %__block_stub_0.6.exit
  unreachable

Handler_0x1d90.exit.i52:                          ; preds = %1494, %1496, %1498, %1500, %1502, %1504, %1507, %1515, %1518, %1521, %1523
  %1530 = phi i32 [ %1522, %1521 ], [ %1495, %1494 ], [ %1497, %1496 ], [ %1499, %1498 ], [ %1501, %1500 ], [ %1503, %1502 ], [ %1506, %1504 ], [ %1448, %1507 ], [ %1517, %1515 ], [ %1448, %1518 ], [ %1528, %1523 ]
  %1531 = load i64, ptr %66, align 1, !alias.scope !3216
  %1532 = load i32, ptr %68, align 1, !alias.scope !3219
  %1533 = trunc i32 %1532 to i16
  %1534 = getelementptr inbounds nuw i8, ptr %4, i64 %1531
  store i16 %1533, ptr %1534, align 1, !alias.scope !3222
  store i32 0, ptr %72, align 1, !alias.scope !3225
  store i32 %1004, ptr %127, align 1, !alias.scope !3228
  store i32 0, ptr %128, align 1, !alias.scope !3231
  store i32 %727, ptr %409, align 1, !alias.scope !3234
  store i32 %1011, ptr %129, align 1, !alias.scope !3237
  %1535 = zext i32 %1490 to i64
  switch i64 %1107, label %1571 [
    i64 0, label %1536
    i64 1, label %1538
    i64 2, label %1540
    i64 3, label %1542
    i64 4, label %1544
    i64 5, label %1546
    i64 6, label %1549
    i64 7, label %1560
  ]

1536:                                             ; preds = %Handler_0x1d90.exit.i52
  %1537 = add i32 %1490, %1012
  br label %__block_stub_0.5.exit

1538:                                             ; preds = %Handler_0x1d90.exit.i52
  %1539 = sub i32 %1490, %1012
  br label %__block_stub_0.5.exit

1540:                                             ; preds = %Handler_0x1d90.exit.i52
  %1541 = and i32 %1490, %1012
  br label %__block_stub_0.5.exit

1542:                                             ; preds = %Handler_0x1d90.exit.i52
  %1543 = or i32 %1490, %1012
  br label %__block_stub_0.5.exit

1544:                                             ; preds = %Handler_0x1d90.exit.i52
  %1545 = xor i32 %1490, %1012
  br label %__block_stub_0.5.exit

1546:                                             ; preds = %Handler_0x1d90.exit.i52
  %1547 = and i32 %1490, 65535
  %1548 = xor i32 %1547, 65535
  br label %__block_stub_0.5.exit

1549:                                             ; preds = %Handler_0x1d90.exit.i52
  %1550 = and i32 %1012, 15
  %1551 = trunc nuw nsw i32 %1550 to i8
  switch i8 %1551, label %1552 [
    i8 0, label %__block_stub_0.5.exit
    i8 1, label %1557
  ]

1552:                                             ; preds = %1549
  %1553 = add nsw i32 %1550, -1
  %1554 = zext nneg i32 %1553 to i64
  %1555 = shl nuw nsw i64 %1535, %1554
  %1556 = trunc i64 %1555 to i32
  br label %1557

1557:                                             ; preds = %1552, %1549
  %1558 = phi i32 [ %1556, %1552 ], [ %1490, %1549 ]
  %1559 = shl i32 %1558, 1
  br label %__block_stub_0.5.exit

1560:                                             ; preds = %Handler_0x1d90.exit.i52
  %1561 = and i32 %1012, 15
  %1562 = trunc nuw nsw i32 %1561 to i8
  switch i8 %1562, label %1565 [
    i8 0, label %__block_stub_0.5.exit
    i8 1, label %1563
  ]

1563:                                             ; preds = %1560
  %1564 = lshr i32 %1490, 1
  br label %__block_stub_0.5.exit

1565:                                             ; preds = %1560
  %1566 = add nsw i32 %1561, -1
  %1567 = zext nneg i32 %1566 to i64
  %1568 = lshr i64 %1535, %1567
  %1569 = lshr i64 %1568, 1
  %1570 = trunc nuw nsw i64 %1569 to i32
  br label %__block_stub_0.5.exit

1571:                                             ; preds = %Handler_0x1d90.exit.i52
  unreachable

__block_stub_0.5.exit:                            ; preds = %1536, %1538, %1540, %1542, %1544, %1546, %1549, %1557, %1560, %1563, %1565
  %1572 = phi i32 [ %1564, %1563 ], [ %1537, %1536 ], [ %1539, %1538 ], [ %1541, %1540 ], [ %1543, %1542 ], [ %1545, %1544 ], [ %1548, %1546 ], [ %1490, %1549 ], [ %1559, %1557 ], [ %1490, %1560 ], [ %1570, %1565 ]
  store i32 %1572, ptr %134, align 1, !alias.scope !3240
  store i8 %1147, ptr %333, align 1, !alias.scope !3243
  store i8 %1056, ptr %338, align 1, !alias.scope !3246
  store i8 %1059, ptr %408, align 1, !alias.scope !3249
  store i32 %75, ptr %73, align 1, !alias.scope !3252
  store i16 %1005, ptr %342, align 1, !alias.scope !3255
  %1573 = load i16, ptr %1149, align 1, !alias.scope !3258
  %1574 = zext i16 %1573 to i32
  store i32 %1574, ptr %10, align 1, !alias.scope !3261
  store i32 2, ptr %11, align 1, !alias.scope !3264
  %1575 = zext i32 %1530 to i64
  switch i64 %1156, label %1611 [
    i64 0, label %1576
    i64 1, label %1578
    i64 2, label %1580
    i64 3, label %1582
    i64 4, label %1584
    i64 5, label %1586
    i64 6, label %1589
    i64 7, label %1600
  ]

1576:                                             ; preds = %__block_stub_0.5.exit
  %1577 = add i32 %1530, %1152
  br label %Handler_0x1d90.exit.i56

1578:                                             ; preds = %__block_stub_0.5.exit
  %1579 = sub i32 %1530, %1152
  br label %Handler_0x1d90.exit.i56

1580:                                             ; preds = %__block_stub_0.5.exit
  %1581 = and i32 %1530, %1152
  br label %Handler_0x1d90.exit.i56

1582:                                             ; preds = %__block_stub_0.5.exit
  %1583 = or i32 %1530, %1152
  br label %Handler_0x1d90.exit.i56

1584:                                             ; preds = %__block_stub_0.5.exit
  %1585 = xor i32 %1530, %1152
  br label %Handler_0x1d90.exit.i56

1586:                                             ; preds = %__block_stub_0.5.exit
  %1587 = and i32 %1530, 65535
  %1588 = xor i32 %1587, 65535
  br label %Handler_0x1d90.exit.i56

1589:                                             ; preds = %__block_stub_0.5.exit
  %1590 = and i32 %1152, 15
  %1591 = trunc nuw nsw i32 %1590 to i8
  switch i8 %1591, label %1592 [
    i8 0, label %Handler_0x1d90.exit.i56
    i8 1, label %1597
  ]

1592:                                             ; preds = %1589
  %1593 = add nsw i32 %1590, -1
  %1594 = zext nneg i32 %1593 to i64
  %1595 = shl nuw nsw i64 %1575, %1594
  %1596 = trunc i64 %1595 to i32
  br label %1597

1597:                                             ; preds = %1592, %1589
  %1598 = phi i32 [ %1596, %1592 ], [ %1530, %1589 ]
  %1599 = shl i32 %1598, 1
  br label %Handler_0x1d90.exit.i56

1600:                                             ; preds = %__block_stub_0.5.exit
  %1601 = and i32 %1152, 15
  %1602 = trunc nuw nsw i32 %1601 to i8
  switch i8 %1602, label %1605 [
    i8 0, label %Handler_0x1d90.exit.i56
    i8 1, label %1603
  ]

1603:                                             ; preds = %1600
  %1604 = lshr i32 %1530, 1
  br label %Handler_0x1d90.exit.i56

1605:                                             ; preds = %1600
  %1606 = add nsw i32 %1601, -1
  %1607 = zext nneg i32 %1606 to i64
  %1608 = lshr i64 %1575, %1607
  %1609 = lshr i64 %1608, 1
  %1610 = trunc nuw nsw i64 %1609 to i32
  br label %Handler_0x1d90.exit.i56

1611:                                             ; preds = %__block_stub_0.5.exit
  unreachable

Handler_0x1d90.exit.i56:                          ; preds = %1576, %1578, %1580, %1582, %1584, %1586, %1589, %1597, %1600, %1603, %1605
  %1612 = phi i32 [ %1604, %1603 ], [ %1577, %1576 ], [ %1579, %1578 ], [ %1581, %1580 ], [ %1583, %1582 ], [ %1585, %1584 ], [ %1588, %1586 ], [ %1530, %1589 ], [ %1599, %1597 ], [ %1530, %1600 ], [ %1610, %1605 ]
  store i32 %1612, ptr %14, align 1, !alias.scope !3267
  store i32 %60, ptr %58, align 1, !alias.scope !3270
  %1613 = load i64, ptr %66, align 1, !alias.scope !3273
  %1614 = load i32, ptr %68, align 1, !alias.scope !3276
  %1615 = trunc i32 %1614 to i16
  %1616 = getelementptr inbounds nuw i8, ptr %4, i64 %1613
  store i16 %1615, ptr %1616, align 1, !alias.scope !3279
  %1617 = load i64, ptr %389, align 1, !alias.scope !3282
  %1618 = getelementptr inbounds nuw i8, ptr %4, i64 %1617
  %1619 = load i16, ptr %1618, align 1, !alias.scope !3285
  %1620 = zext i16 %1619 to i32
  store i32 %1620, ptr %390, align 1, !alias.scope !3288
  %1621 = load i32, ptr %394, align 1, !alias.scope !3291
  %1622 = zext i32 %1621 to i64
  %1623 = add nuw nsw i64 %1622, 2
  %1624 = load i32, ptr %395, align 1, !alias.scope !3294
  %1625 = zext i32 %1624 to i64
  %1626 = icmp samesign ugt i64 %1623, %1625
  br i1 %1626, label %inst_0x1dba.i1.i, label %Handler_0x1d90.exit2.i

inst_0x1dba.i1.i:                                 ; preds = %Handler_0x1d90.exit.i56
  tail call void @exit(i32 1) #15
  unreachable

Handler_0x1d90.exit2.i:                           ; preds = %Handler_0x1d90.exit.i56
  %1627 = load i32, ptr %411, align 1, !alias.scope !3297
  %1628 = zext i32 %1627 to i64
  %1629 = load i64, ptr %412, align 1, !alias.scope !3300
  %1630 = getelementptr i8, ptr %4, i64 %1629
  %1631 = getelementptr i8, ptr %1630, i64 %1628
  %1632 = load i8, ptr %1631, align 1, !alias.scope !3303
  %1633 = zext i8 %1632 to i32
  store i32 %1633, ptr %182, align 1, !alias.scope !3306
  switch i64 %1156, label %1669 [
    i64 0, label %1634
    i64 1, label %1636
    i64 2, label %1638
    i64 3, label %1640
    i64 4, label %1642
    i64 5, label %1644
    i64 6, label %1647
    i64 7, label %1658
  ]

1634:                                             ; preds = %Handler_0x1d90.exit2.i
  %1635 = add i32 %848, %766
  br label %Handler_0x1a30.exit3.i

1636:                                             ; preds = %Handler_0x1d90.exit2.i
  %1637 = sub i32 %766, %848
  br label %Handler_0x1a30.exit3.i

1638:                                             ; preds = %Handler_0x1d90.exit2.i
  %1639 = and i32 %848, %766
  br label %Handler_0x1a30.exit3.i

1640:                                             ; preds = %Handler_0x1d90.exit2.i
  %1641 = or i32 %848, %766
  br label %Handler_0x1a30.exit3.i

1642:                                             ; preds = %Handler_0x1d90.exit2.i
  %1643 = xor i32 %848, %766
  br label %Handler_0x1a30.exit3.i

1644:                                             ; preds = %Handler_0x1d90.exit2.i
  %1645 = and i32 %766, 65535
  %1646 = xor i32 %1645, 65535
  br label %Handler_0x1a30.exit3.i

1647:                                             ; preds = %Handler_0x1d90.exit2.i
  %1648 = and i32 %848, 15
  %1649 = trunc nuw nsw i32 %1648 to i8
  switch i8 %1649, label %1650 [
    i8 0, label %Handler_0x1a30.exit3.i
    i8 1, label %1655
  ]

1650:                                             ; preds = %1647
  %1651 = add nsw i32 %1648, -1
  %1652 = zext nneg i32 %1651 to i64
  %1653 = shl nuw nsw i64 %774, %1652
  %1654 = trunc i64 %1653 to i32
  br label %1655

1655:                                             ; preds = %1650, %1647
  %1656 = phi i32 [ %1654, %1650 ], [ %766, %1647 ]
  %1657 = shl i32 %1656, 1
  br label %Handler_0x1a30.exit3.i

1658:                                             ; preds = %Handler_0x1d90.exit2.i
  %1659 = and i32 %848, 15
  %1660 = trunc nuw nsw i32 %1659 to i8
  switch i8 %1660, label %1663 [
    i8 0, label %Handler_0x1a30.exit3.i
    i8 1, label %1661
  ]

1661:                                             ; preds = %1658
  %1662 = lshr i32 %766, 1
  br label %Handler_0x1a30.exit3.i

1663:                                             ; preds = %1658
  %1664 = add nsw i32 %1659, -1
  %1665 = zext nneg i32 %1664 to i64
  %1666 = lshr i64 %774, %1665
  %1667 = lshr i64 %1666, 1
  %1668 = trunc nuw nsw i64 %1667 to i32
  br label %Handler_0x1a30.exit3.i

1669:                                             ; preds = %Handler_0x1d90.exit2.i
  unreachable

Handler_0x1a30.exit3.i:                           ; preds = %1663, %1661, %1658, %1655, %1647, %1644, %1642, %1640, %1638, %1636, %1634
  %1670 = phi i32 [ %1662, %1661 ], [ %1635, %1634 ], [ %1637, %1636 ], [ %1639, %1638 ], [ %1641, %1640 ], [ %1643, %1642 ], [ %1646, %1644 ], [ %766, %1647 ], [ %1657, %1655 ], [ %766, %1658 ], [ %1668, %1663 ]
  %1671 = load i32, ptr %234, align 1, !alias.scope !3309
  %1672 = zext i32 %1671 to i64
  %1673 = getelementptr i8, ptr %1630, i64 %1672
  %1674 = load i8, ptr %1673, align 1, !alias.scope !3312
  %1675 = zext i8 %1674 to i32
  store i32 %1675, ptr %234, align 1, !alias.scope !3315
  %1676 = zext i32 %1670 to i64
  switch i64 %1015, label %1712 [
    i64 0, label %1677
    i64 1, label %1679
    i64 2, label %1681
    i64 3, label %1683
    i64 4, label %1685
    i64 5, label %1687
    i64 6, label %1690
    i64 7, label %1701
  ]

1677:                                             ; preds = %Handler_0x1a30.exit3.i
  %1678 = add i32 %1670, %848
  br label %Handler_0x1a30.exit4.i57

1679:                                             ; preds = %Handler_0x1a30.exit3.i
  %1680 = sub i32 %1670, %848
  br label %Handler_0x1a30.exit4.i57

1681:                                             ; preds = %Handler_0x1a30.exit3.i
  %1682 = and i32 %1670, %848
  br label %Handler_0x1a30.exit4.i57

1683:                                             ; preds = %Handler_0x1a30.exit3.i
  %1684 = or i32 %1670, %848
  br label %Handler_0x1a30.exit4.i57

1685:                                             ; preds = %Handler_0x1a30.exit3.i
  %1686 = xor i32 %1670, %848
  br label %Handler_0x1a30.exit4.i57

1687:                                             ; preds = %Handler_0x1a30.exit3.i
  %1688 = and i32 %1670, 65535
  %1689 = xor i32 %1688, 65535
  br label %Handler_0x1a30.exit4.i57

1690:                                             ; preds = %Handler_0x1a30.exit3.i
  %1691 = and i32 %848, 15
  %1692 = trunc nuw nsw i32 %1691 to i8
  switch i8 %1692, label %1693 [
    i8 0, label %Handler_0x1a30.exit4.i57
    i8 1, label %1698
  ]

1693:                                             ; preds = %1690
  %1694 = add nsw i32 %1691, -1
  %1695 = zext nneg i32 %1694 to i64
  %1696 = shl nuw nsw i64 %1676, %1695
  %1697 = trunc i64 %1696 to i32
  br label %1698

1698:                                             ; preds = %1693, %1690
  %1699 = phi i32 [ %1697, %1693 ], [ %1670, %1690 ]
  %1700 = shl i32 %1699, 1
  br label %Handler_0x1a30.exit4.i57

1701:                                             ; preds = %Handler_0x1a30.exit3.i
  %1702 = and i32 %848, 15
  %1703 = trunc nuw nsw i32 %1702 to i8
  switch i8 %1703, label %1706 [
    i8 0, label %Handler_0x1a30.exit4.i57
    i8 1, label %1704
  ]

1704:                                             ; preds = %1701
  %1705 = lshr i32 %1670, 1
  br label %Handler_0x1a30.exit4.i57

1706:                                             ; preds = %1701
  %1707 = add nsw i32 %1702, -1
  %1708 = zext nneg i32 %1707 to i64
  %1709 = lshr i64 %1676, %1708
  %1710 = lshr i64 %1709, 1
  %1711 = trunc nuw nsw i64 %1710 to i32
  br label %Handler_0x1a30.exit4.i57

1712:                                             ; preds = %Handler_0x1a30.exit3.i
  unreachable

Handler_0x1a30.exit4.i57:                         ; preds = %1706, %1704, %1701, %1698, %1690, %1687, %1685, %1683, %1681, %1679, %1677
  %1713 = phi i32 [ %1705, %1704 ], [ %1678, %1677 ], [ %1680, %1679 ], [ %1682, %1681 ], [ %1684, %1683 ], [ %1686, %1685 ], [ %1689, %1687 ], [ %1670, %1690 ], [ %1700, %1698 ], [ %1670, %1701 ], [ %1711, %1706 ]
  store i32 %1713, ptr %233, align 1, !alias.scope !3318
  %1714 = zext i32 %1572 to i64
  %1715 = load i64, ptr %285, align 1, !alias.scope !3321
  %1716 = add i64 %1715, -6368
  %1717 = tail call i64 @llvm.fshl.i64(i64 %1716, i64 %1716, i64 60)
  switch i64 %1717, label %1753 [
    i64 0, label %1718
    i64 1, label %1720
    i64 2, label %1722
    i64 3, label %1724
    i64 4, label %1726
    i64 5, label %1728
    i64 6, label %1731
    i64 7, label %1742
  ]

1718:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1719 = add i32 %1713, %1572
  br label %Handler_0x1a30.exit5.i58

1720:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1721 = sub i32 %1572, %1713
  br label %Handler_0x1a30.exit5.i58

1722:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1723 = and i32 %1713, %1572
  br label %Handler_0x1a30.exit5.i58

1724:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1725 = or i32 %1713, %1572
  br label %Handler_0x1a30.exit5.i58

1726:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1727 = xor i32 %1713, %1572
  br label %Handler_0x1a30.exit5.i58

1728:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1729 = and i32 %1572, 65535
  %1730 = xor i32 %1729, 65535
  br label %Handler_0x1a30.exit5.i58

1731:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1732 = and i32 %1713, 15
  %1733 = trunc nuw nsw i32 %1732 to i8
  switch i8 %1733, label %1734 [
    i8 0, label %Handler_0x1a30.exit5.i58
    i8 1, label %1739
  ]

1734:                                             ; preds = %1731
  %1735 = add nsw i32 %1732, -1
  %1736 = zext nneg i32 %1735 to i64
  %1737 = shl nuw nsw i64 %1714, %1736
  %1738 = trunc i64 %1737 to i32
  br label %1739

1739:                                             ; preds = %1734, %1731
  %1740 = phi i32 [ %1738, %1734 ], [ %1572, %1731 ]
  %1741 = shl i32 %1740, 1
  br label %Handler_0x1a30.exit5.i58

1742:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1743 = and i32 %1713, 15
  %1744 = trunc nuw nsw i32 %1743 to i8
  switch i8 %1744, label %1747 [
    i8 0, label %Handler_0x1a30.exit5.i58
    i8 1, label %1745
  ]

1745:                                             ; preds = %1742
  %1746 = lshr i32 %1572, 1
  br label %Handler_0x1a30.exit5.i58

1747:                                             ; preds = %1742
  %1748 = add nsw i32 %1743, -1
  %1749 = zext nneg i32 %1748 to i64
  %1750 = lshr i64 %1714, %1749
  %1751 = lshr i64 %1750, 1
  %1752 = trunc nuw nsw i64 %1751 to i32
  br label %Handler_0x1a30.exit5.i58

1753:                                             ; preds = %Handler_0x1a30.exit4.i57
  unreachable

Handler_0x1a30.exit5.i58:                         ; preds = %1747, %1745, %1742, %1739, %1731, %1728, %1726, %1724, %1722, %1720, %1718
  %1754 = phi i32 [ %1746, %1745 ], [ %1719, %1718 ], [ %1721, %1720 ], [ %1723, %1722 ], [ %1725, %1724 ], [ %1727, %1726 ], [ %1730, %1728 ], [ %1572, %1731 ], [ %1741, %1739 ], [ %1572, %1742 ], [ %1752, %1747 ]
  store i32 %1754, ptr %134, align 1, !alias.scope !3324
  store i32 2, ptr %192, align 1, !alias.scope !3327
  switch i64 %1156, label %1790 [
    i64 0, label %1755
    i64 1, label %1757
    i64 2, label %1759
    i64 3, label %1761
    i64 4, label %1763
    i64 5, label %1765
    i64 6, label %1768
    i64 7, label %1779
  ]

1755:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1756 = add i32 %848, %766
  br label %__block_stub_0.21.exit

1757:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1758 = sub i32 %766, %848
  br label %__block_stub_0.21.exit

1759:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1760 = and i32 %848, %766
  br label %__block_stub_0.21.exit

1761:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1762 = or i32 %848, %766
  br label %__block_stub_0.21.exit

1763:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1764 = xor i32 %848, %766
  br label %__block_stub_0.21.exit

1765:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1766 = and i32 %766, 65535
  %1767 = xor i32 %1766, 65535
  br label %__block_stub_0.21.exit

1768:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1769 = and i32 %848, 15
  %1770 = trunc nuw nsw i32 %1769 to i8
  switch i8 %1770, label %1771 [
    i8 0, label %__block_stub_0.21.exit
    i8 1, label %1776
  ]

1771:                                             ; preds = %1768
  %1772 = add nsw i32 %1769, -1
  %1773 = zext nneg i32 %1772 to i64
  %1774 = shl nuw nsw i64 %774, %1773
  %1775 = trunc i64 %1774 to i32
  br label %1776

1776:                                             ; preds = %1771, %1768
  %1777 = phi i32 [ %1775, %1771 ], [ %766, %1768 ]
  %1778 = shl i32 %1777, 1
  br label %__block_stub_0.21.exit

1779:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1780 = and i32 %848, 15
  %1781 = trunc nuw nsw i32 %1780 to i8
  switch i8 %1781, label %1784 [
    i8 0, label %__block_stub_0.21.exit
    i8 1, label %1782
  ]

1782:                                             ; preds = %1779
  %1783 = lshr i32 %766, 1
  br label %__block_stub_0.21.exit

1784:                                             ; preds = %1779
  %1785 = add nsw i32 %1780, -1
  %1786 = zext nneg i32 %1785 to i64
  %1787 = lshr i64 %774, %1786
  %1788 = lshr i64 %1787, 1
  %1789 = trunc nuw nsw i64 %1788 to i32
  br label %__block_stub_0.21.exit

1790:                                             ; preds = %Handler_0x1a30.exit5.i58
  unreachable

__block_stub_0.21.exit:                           ; preds = %1755, %1757, %1759, %1761, %1763, %1765, %1768, %1776, %1779, %1782, %1784
  %1791 = phi i32 [ %1783, %1782 ], [ %1756, %1755 ], [ %1758, %1757 ], [ %1760, %1759 ], [ %1762, %1761 ], [ %1764, %1763 ], [ %1767, %1765 ], [ %766, %1768 ], [ %1778, %1776 ], [ %766, %1779 ], [ %1789, %1784 ]
  store i32 %1791, ptr %391, align 1, !alias.scope !3330
  store i32 %533, ptr %393, align 1, !alias.scope !3333
  %1792 = load i64, ptr %402, align 1, !alias.scope !3336
  %1793 = load i32, ptr %403, align 1, !alias.scope !3339
  %1794 = trunc i32 %1793 to i16
  %1795 = getelementptr inbounds nuw i8, ptr %4, i64 %1792
  store i16 %1794, ptr %1795, align 1, !alias.scope !3342
  store i16 %1005, ptr %406, align 1, !alias.scope !3345
  store i16 12, ptr %0, align 2, !alias.scope !2583
  store i16 12, ptr %1, align 2, !alias.scope !2583
  store i16 8, ptr %2, align 2, !alias.scope !2583
  store i16 1, ptr %3, align 2, !alias.scope !2583
  store i16 106, ptr %4, align 2, !alias.scope !2583
  %1796 = load i16, ptr %1149, align 1, !alias.scope !3348
  %1797 = zext i16 %1796 to i32
  store i32 %1797, ptr %10, align 1, !alias.scope !3351
  store i32 1, ptr %11, align 1, !alias.scope !3354
  %1798 = zext i32 %1612 to i64
  switch i64 %1156, label %1821 [
    i64 0, label %1822
    i64 1, label %1834
    i64 2, label %1846
    i64 3, label %1858
    i64 4, label %1870
    i64 5, label %1882
    i64 6, label %1799
    i64 7, label %1810
  ]

1799:                                             ; preds = %__block_stub_0.21.exit
  %1800 = and i32 %1152, 15
  %1801 = trunc nuw nsw i32 %1800 to i8
  switch i8 %1801, label %1802 [
    i8 0, label %1896
    i8 1, label %1807
  ]

1802:                                             ; preds = %1799
  %1803 = add nsw i32 %1800, -1
  %1804 = zext nneg i32 %1803 to i64
  %1805 = shl nuw nsw i64 %1798, %1804
  %1806 = trunc i64 %1805 to i32
  br label %1807

1807:                                             ; preds = %1802, %1799
  %1808 = phi i32 [ %1806, %1802 ], [ %1612, %1799 ]
  %1809 = shl i32 %1808, 1
  br label %1896

1810:                                             ; preds = %__block_stub_0.21.exit
  %1811 = and i32 %1152, 15
  %1812 = trunc nuw nsw i32 %1811 to i8
  switch i8 %1812, label %1815 [
    i8 0, label %1917
    i8 1, label %1813
  ]

1813:                                             ; preds = %1810
  %1814 = lshr i32 %1612, 1
  br label %1917

1815:                                             ; preds = %1810
  %1816 = add nsw i32 %1811, -1
  %1817 = zext nneg i32 %1816 to i64
  %1818 = lshr i64 %1798, %1817
  %1819 = lshr i64 %1818, 1
  %1820 = trunc nuw nsw i64 %1819 to i32
  br label %1917

1821:                                             ; preds = %__block_stub_0.21.exit
  unreachable

1822:                                             ; preds = %__block_stub_0.21.exit
  %1823 = add i32 %1612, %1152
  store i32 %1823, ptr %14, align 1, !alias.scope !3357
  store i32 %60, ptr %58, align 1, !alias.scope !3360
  %1824 = load i64, ptr %66, align 1, !alias.scope !3363
  %1825 = load i32, ptr %68, align 1, !alias.scope !3366
  %1826 = trunc i32 %1825 to i16
  %1827 = getelementptr inbounds nuw i8, ptr %4, i64 %1824
  store i16 %1826, ptr %1827, align 1, !alias.scope !3369
  %1828 = load i16, ptr %1618, align 1, !alias.scope !3372
  %1829 = zext i16 %1828 to i32
  store i32 %1829, ptr %390, align 1, !alias.scope !3375
  %1830 = load i8, ptr %1631, align 1, !alias.scope !3378
  %1831 = zext i8 %1830 to i32
  store i32 %1831, ptr %182, align 1, !alias.scope !3381
  %1832 = zext i32 %1791 to i64
  %1833 = add i32 %1791, %848
  br label %Handler_0x1a30.exit3.i64

1834:                                             ; preds = %__block_stub_0.21.exit
  %1835 = sub i32 %1612, %1152
  store i32 %1835, ptr %14, align 1, !alias.scope !3357
  store i32 %60, ptr %58, align 1, !alias.scope !3360
  %1836 = load i64, ptr %66, align 1, !alias.scope !3363
  %1837 = load i32, ptr %68, align 1, !alias.scope !3366
  %1838 = trunc i32 %1837 to i16
  %1839 = getelementptr inbounds nuw i8, ptr %4, i64 %1836
  store i16 %1838, ptr %1839, align 1, !alias.scope !3369
  %1840 = load i16, ptr %1618, align 1, !alias.scope !3372
  %1841 = zext i16 %1840 to i32
  store i32 %1841, ptr %390, align 1, !alias.scope !3375
  %1842 = load i8, ptr %1631, align 1, !alias.scope !3378
  %1843 = zext i8 %1842 to i32
  store i32 %1843, ptr %182, align 1, !alias.scope !3381
  %1844 = zext i32 %1791 to i64
  %1845 = sub i32 %1791, %848
  br label %Handler_0x1a30.exit3.i64

1846:                                             ; preds = %__block_stub_0.21.exit
  %1847 = and i32 %1612, %1152
  store i32 %1847, ptr %14, align 1, !alias.scope !3357
  store i32 %60, ptr %58, align 1, !alias.scope !3360
  %1848 = load i64, ptr %66, align 1, !alias.scope !3363
  %1849 = load i32, ptr %68, align 1, !alias.scope !3366
  %1850 = trunc i32 %1849 to i16
  %1851 = getelementptr inbounds nuw i8, ptr %4, i64 %1848
  store i16 %1850, ptr %1851, align 1, !alias.scope !3369
  %1852 = load i16, ptr %1618, align 1, !alias.scope !3372
  %1853 = zext i16 %1852 to i32
  store i32 %1853, ptr %390, align 1, !alias.scope !3375
  %1854 = load i8, ptr %1631, align 1, !alias.scope !3378
  %1855 = zext i8 %1854 to i32
  store i32 %1855, ptr %182, align 1, !alias.scope !3381
  %1856 = zext i32 %1791 to i64
  %1857 = and i32 %1791, %848
  br label %Handler_0x1a30.exit3.i64

1858:                                             ; preds = %__block_stub_0.21.exit
  %1859 = or i32 %1612, %1152
  store i32 %1859, ptr %14, align 1, !alias.scope !3357
  store i32 %60, ptr %58, align 1, !alias.scope !3360
  %1860 = load i64, ptr %66, align 1, !alias.scope !3363
  %1861 = load i32, ptr %68, align 1, !alias.scope !3366
  %1862 = trunc i32 %1861 to i16
  %1863 = getelementptr inbounds nuw i8, ptr %4, i64 %1860
  store i16 %1862, ptr %1863, align 1, !alias.scope !3369
  %1864 = load i16, ptr %1618, align 1, !alias.scope !3372
  %1865 = zext i16 %1864 to i32
  store i32 %1865, ptr %390, align 1, !alias.scope !3375
  %1866 = load i8, ptr %1631, align 1, !alias.scope !3378
  %1867 = zext i8 %1866 to i32
  store i32 %1867, ptr %182, align 1, !alias.scope !3381
  %1868 = zext i32 %1791 to i64
  %1869 = or i32 %1791, %848
  br label %Handler_0x1a30.exit3.i64

1870:                                             ; preds = %__block_stub_0.21.exit
  %1871 = xor i32 %1612, %1152
  store i32 %1871, ptr %14, align 1, !alias.scope !3357
  store i32 %60, ptr %58, align 1, !alias.scope !3360
  %1872 = load i64, ptr %66, align 1, !alias.scope !3363
  %1873 = load i32, ptr %68, align 1, !alias.scope !3366
  %1874 = trunc i32 %1873 to i16
  %1875 = getelementptr inbounds nuw i8, ptr %4, i64 %1872
  store i16 %1874, ptr %1875, align 1, !alias.scope !3369
  %1876 = load i16, ptr %1618, align 1, !alias.scope !3372
  %1877 = zext i16 %1876 to i32
  store i32 %1877, ptr %390, align 1, !alias.scope !3375
  %1878 = load i8, ptr %1631, align 1, !alias.scope !3378
  %1879 = zext i8 %1878 to i32
  store i32 %1879, ptr %182, align 1, !alias.scope !3381
  %1880 = zext i32 %1791 to i64
  %1881 = xor i32 %1791, %848
  br label %Handler_0x1a30.exit3.i64

1882:                                             ; preds = %__block_stub_0.21.exit
  %1883 = and i32 %1612, 65535
  %1884 = xor i32 %1883, 65535
  store i32 %1884, ptr %14, align 1, !alias.scope !3357
  store i32 %60, ptr %58, align 1, !alias.scope !3360
  %1885 = load i64, ptr %66, align 1, !alias.scope !3363
  %1886 = load i32, ptr %68, align 1, !alias.scope !3366
  %1887 = trunc i32 %1886 to i16
  %1888 = getelementptr inbounds nuw i8, ptr %4, i64 %1885
  store i16 %1887, ptr %1888, align 1, !alias.scope !3369
  %1889 = load i16, ptr %1618, align 1, !alias.scope !3372
  %1890 = zext i16 %1889 to i32
  store i32 %1890, ptr %390, align 1, !alias.scope !3375
  %1891 = load i8, ptr %1631, align 1, !alias.scope !3378
  %1892 = zext i8 %1891 to i32
  store i32 %1892, ptr %182, align 1, !alias.scope !3381
  %1893 = zext i32 %1791 to i64
  %1894 = and i32 %1791, 65535
  %1895 = xor i32 %1894, 65535
  br label %Handler_0x1a30.exit3.i64

1896:                                             ; preds = %1807, %1799
  %1897 = phi i32 [ %1612, %1799 ], [ %1809, %1807 ]
  store i32 %1897, ptr %14, align 1, !alias.scope !3357
  store i32 %60, ptr %58, align 1, !alias.scope !3360
  %1898 = load i64, ptr %66, align 1, !alias.scope !3363
  %1899 = load i32, ptr %68, align 1, !alias.scope !3366
  %1900 = trunc i32 %1899 to i16
  %1901 = getelementptr inbounds nuw i8, ptr %4, i64 %1898
  store i16 %1900, ptr %1901, align 1, !alias.scope !3369
  %1902 = load i16, ptr %1618, align 1, !alias.scope !3372
  %1903 = zext i16 %1902 to i32
  store i32 %1903, ptr %390, align 1, !alias.scope !3375
  %1904 = load i8, ptr %1631, align 1, !alias.scope !3378
  %1905 = zext i8 %1904 to i32
  store i32 %1905, ptr %182, align 1, !alias.scope !3381
  %1906 = zext i32 %1791 to i64
  %1907 = and i32 %848, 15
  %1908 = trunc nuw nsw i32 %1907 to i8
  switch i8 %1908, label %1909 [
    i8 0, label %Handler_0x1a30.exit3.i64
    i8 1, label %1914
  ]

1909:                                             ; preds = %1896
  %1910 = add nsw i32 %1907, -1
  %1911 = zext nneg i32 %1910 to i64
  %1912 = shl nuw nsw i64 %1906, %1911
  %1913 = trunc i64 %1912 to i32
  br label %1914

1914:                                             ; preds = %1909, %1896
  %1915 = phi i32 [ %1913, %1909 ], [ %1791, %1896 ]
  %1916 = shl i32 %1915, 1
  br label %Handler_0x1a30.exit3.i64

1917:                                             ; preds = %1815, %1813, %1810
  %1918 = phi i32 [ %1820, %1815 ], [ %1612, %1810 ], [ %1814, %1813 ]
  store i32 %1918, ptr %14, align 1, !alias.scope !3357
  store i32 %60, ptr %58, align 1, !alias.scope !3360
  %1919 = load i64, ptr %66, align 1, !alias.scope !3363
  %1920 = load i32, ptr %68, align 1, !alias.scope !3366
  %1921 = trunc i32 %1920 to i16
  %1922 = getelementptr inbounds nuw i8, ptr %4, i64 %1919
  store i16 %1921, ptr %1922, align 1, !alias.scope !3369
  %1923 = load i16, ptr %1618, align 1, !alias.scope !3372
  %1924 = zext i16 %1923 to i32
  store i32 %1924, ptr %390, align 1, !alias.scope !3375
  %1925 = load i8, ptr %1631, align 1, !alias.scope !3378
  %1926 = zext i8 %1925 to i32
  store i32 %1926, ptr %182, align 1, !alias.scope !3381
  %1927 = zext i32 %1791 to i64
  %1928 = and i32 %848, 15
  %1929 = trunc nuw nsw i32 %1928 to i8
  switch i8 %1929, label %1932 [
    i8 0, label %Handler_0x1a30.exit3.i64
    i8 1, label %1930
  ]

1930:                                             ; preds = %1917
  %1931 = lshr i32 %1791, 1
  br label %Handler_0x1a30.exit3.i64

1932:                                             ; preds = %1917
  %1933 = add nsw i32 %1928, -1
  %1934 = zext nneg i32 %1933 to i64
  %1935 = lshr i64 %1927, %1934
  %1936 = lshr i64 %1935, 1
  %1937 = trunc nuw nsw i64 %1936 to i32
  br label %Handler_0x1a30.exit3.i64

Handler_0x1a30.exit3.i64:                         ; preds = %1932, %1930, %1917, %1914, %1896, %1882, %1870, %1858, %1846, %1834, %1822
  %1938 = phi i64 [ %1927, %1930 ], [ %1832, %1822 ], [ %1844, %1834 ], [ %1856, %1846 ], [ %1868, %1858 ], [ %1880, %1870 ], [ %1893, %1882 ], [ %1906, %1896 ], [ %1906, %1914 ], [ %1927, %1917 ], [ %1927, %1932 ]
  %1939 = phi i32 [ %1926, %1930 ], [ %1831, %1822 ], [ %1843, %1834 ], [ %1855, %1846 ], [ %1867, %1858 ], [ %1879, %1870 ], [ %1892, %1882 ], [ %1905, %1896 ], [ %1905, %1914 ], [ %1926, %1917 ], [ %1926, %1932 ]
  %1940 = phi i32 [ %1918, %1930 ], [ %1823, %1822 ], [ %1835, %1834 ], [ %1847, %1846 ], [ %1859, %1858 ], [ %1871, %1870 ], [ %1884, %1882 ], [ %1897, %1896 ], [ %1897, %1914 ], [ %1918, %1917 ], [ %1918, %1932 ]
  %1941 = phi i32 [ %1931, %1930 ], [ %1833, %1822 ], [ %1845, %1834 ], [ %1857, %1846 ], [ %1869, %1858 ], [ %1881, %1870 ], [ %1895, %1882 ], [ %1791, %1896 ], [ %1916, %1914 ], [ %1791, %1917 ], [ %1937, %1932 ]
  %1942 = zext i8 %1674 to i64
  %1943 = getelementptr i8, ptr %1630, i64 %1942
  %1944 = load i8, ptr %1943, align 1, !alias.scope !3384
  %1945 = zext i8 %1944 to i32
  store i32 %1945, ptr %234, align 1, !alias.scope !3387
  %1946 = zext i32 %1941 to i64
  switch i64 %1015, label %1982 [
    i64 0, label %1947
    i64 1, label %1949
    i64 2, label %1951
    i64 3, label %1953
    i64 4, label %1955
    i64 5, label %1957
    i64 6, label %1960
    i64 7, label %1971
  ]

1947:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1948 = add i32 %1941, %848
  br label %Handler_0x1a30.exit4.i65

1949:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1950 = sub i32 %1941, %848
  br label %Handler_0x1a30.exit4.i65

1951:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1952 = and i32 %1941, %848
  br label %Handler_0x1a30.exit4.i65

1953:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1954 = or i32 %1941, %848
  br label %Handler_0x1a30.exit4.i65

1955:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1956 = xor i32 %1941, %848
  br label %Handler_0x1a30.exit4.i65

1957:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1958 = and i32 %1941, 65535
  %1959 = xor i32 %1958, 65535
  br label %Handler_0x1a30.exit4.i65

1960:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1961 = and i32 %848, 15
  %1962 = trunc nuw nsw i32 %1961 to i8
  switch i8 %1962, label %1963 [
    i8 0, label %Handler_0x1a30.exit4.i65
    i8 1, label %1968
  ]

1963:                                             ; preds = %1960
  %1964 = add nsw i32 %1961, -1
  %1965 = zext nneg i32 %1964 to i64
  %1966 = shl nuw nsw i64 %1946, %1965
  %1967 = trunc i64 %1966 to i32
  br label %1968

1968:                                             ; preds = %1963, %1960
  %1969 = phi i32 [ %1967, %1963 ], [ %1941, %1960 ]
  %1970 = shl i32 %1969, 1
  br label %Handler_0x1a30.exit4.i65

1971:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1972 = and i32 %848, 15
  %1973 = trunc nuw nsw i32 %1972 to i8
  switch i8 %1973, label %1976 [
    i8 0, label %Handler_0x1a30.exit4.i65
    i8 1, label %1974
  ]

1974:                                             ; preds = %1971
  %1975 = lshr i32 %1941, 1
  br label %Handler_0x1a30.exit4.i65

1976:                                             ; preds = %1971
  %1977 = add nsw i32 %1972, -1
  %1978 = zext nneg i32 %1977 to i64
  %1979 = lshr i64 %1946, %1978
  %1980 = lshr i64 %1979, 1
  %1981 = trunc nuw nsw i64 %1980 to i32
  br label %Handler_0x1a30.exit4.i65

1982:                                             ; preds = %Handler_0x1a30.exit3.i64
  unreachable

Handler_0x1a30.exit4.i65:                         ; preds = %1976, %1974, %1971, %1968, %1960, %1957, %1955, %1953, %1951, %1949, %1947
  %1983 = phi i32 [ %1975, %1974 ], [ %1948, %1947 ], [ %1950, %1949 ], [ %1952, %1951 ], [ %1954, %1953 ], [ %1956, %1955 ], [ %1959, %1957 ], [ %1941, %1960 ], [ %1970, %1968 ], [ %1941, %1971 ], [ %1981, %1976 ]
  store i32 %1983, ptr %233, align 1, !alias.scope !3390
  %1984 = zext i32 %1754 to i64
  switch i64 %1717, label %2020 [
    i64 0, label %1985
    i64 1, label %1987
    i64 2, label %1989
    i64 3, label %1991
    i64 4, label %1993
    i64 5, label %1995
    i64 6, label %1998
    i64 7, label %2009
  ]

1985:                                             ; preds = %Handler_0x1a30.exit4.i65
  %1986 = add i32 %1983, %1754
  br label %Handler_0x1a30.exit5.i66

1987:                                             ; preds = %Handler_0x1a30.exit4.i65
  %1988 = sub i32 %1754, %1983
  br label %Handler_0x1a30.exit5.i66

1989:                                             ; preds = %Handler_0x1a30.exit4.i65
  %1990 = and i32 %1983, %1754
  br label %Handler_0x1a30.exit5.i66

1991:                                             ; preds = %Handler_0x1a30.exit4.i65
  %1992 = or i32 %1983, %1754
  br label %Handler_0x1a30.exit5.i66

1993:                                             ; preds = %Handler_0x1a30.exit4.i65
  %1994 = xor i32 %1983, %1754
  br label %Handler_0x1a30.exit5.i66

1995:                                             ; preds = %Handler_0x1a30.exit4.i65
  %1996 = and i32 %1754, 65535
  %1997 = xor i32 %1996, 65535
  br label %Handler_0x1a30.exit5.i66

1998:                                             ; preds = %Handler_0x1a30.exit4.i65
  %1999 = and i32 %1983, 15
  %2000 = trunc nuw nsw i32 %1999 to i8
  switch i8 %2000, label %2001 [
    i8 0, label %Handler_0x1a30.exit5.i66
    i8 1, label %2006
  ]

2001:                                             ; preds = %1998
  %2002 = add nsw i32 %1999, -1
  %2003 = zext nneg i32 %2002 to i64
  %2004 = shl nuw nsw i64 %1984, %2003
  %2005 = trunc i64 %2004 to i32
  br label %2006

2006:                                             ; preds = %2001, %1998
  %2007 = phi i32 [ %2005, %2001 ], [ %1754, %1998 ]
  %2008 = shl i32 %2007, 1
  br label %Handler_0x1a30.exit5.i66

2009:                                             ; preds = %Handler_0x1a30.exit4.i65
  %2010 = and i32 %1983, 15
  %2011 = trunc nuw nsw i32 %2010 to i8
  switch i8 %2011, label %2014 [
    i8 0, label %Handler_0x1a30.exit5.i66
    i8 1, label %2012
  ]

2012:                                             ; preds = %2009
  %2013 = lshr i32 %1754, 1
  br label %Handler_0x1a30.exit5.i66

2014:                                             ; preds = %2009
  %2015 = add nsw i32 %2010, -1
  %2016 = zext nneg i32 %2015 to i64
  %2017 = lshr i64 %1984, %2016
  %2018 = lshr i64 %2017, 1
  %2019 = trunc nuw nsw i64 %2018 to i32
  br label %Handler_0x1a30.exit5.i66

2020:                                             ; preds = %Handler_0x1a30.exit4.i65
  unreachable

Handler_0x1a30.exit5.i66:                         ; preds = %2014, %2012, %2009, %2006, %1998, %1995, %1993, %1991, %1989, %1987, %1985
  %2021 = phi i32 [ %2013, %2012 ], [ %1986, %1985 ], [ %1988, %1987 ], [ %1990, %1989 ], [ %1992, %1991 ], [ %1994, %1993 ], [ %1997, %1995 ], [ %1754, %1998 ], [ %2008, %2006 ], [ %1754, %2009 ], [ %2019, %2014 ]
  store i32 %2021, ptr %134, align 1, !alias.scope !3393
  store i32 %75, ptr %73, align 1, !alias.scope !3396
  store i32 2, ptr %192, align 1, !alias.scope !3399
  switch i64 %1156, label %2057 [
    i64 0, label %2022
    i64 1, label %2024
    i64 2, label %2026
    i64 3, label %2028
    i64 4, label %2030
    i64 5, label %2032
    i64 6, label %2035
    i64 7, label %2046
  ]

2022:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2023 = add i32 %1791, %848
  br label %Handler_0x1a30.exit6.i67

2024:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2025 = sub i32 %1791, %848
  br label %Handler_0x1a30.exit6.i67

2026:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2027 = and i32 %1791, %848
  br label %Handler_0x1a30.exit6.i67

2028:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2029 = or i32 %1791, %848
  br label %Handler_0x1a30.exit6.i67

2030:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2031 = xor i32 %1791, %848
  br label %Handler_0x1a30.exit6.i67

2032:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2033 = and i32 %1791, 65535
  %2034 = xor i32 %2033, 65535
  br label %Handler_0x1a30.exit6.i67

2035:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2036 = and i32 %848, 15
  %2037 = trunc nuw nsw i32 %2036 to i8
  switch i8 %2037, label %2038 [
    i8 0, label %Handler_0x1a30.exit6.i67
    i8 1, label %2043
  ]

2038:                                             ; preds = %2035
  %2039 = add nsw i32 %2036, -1
  %2040 = zext nneg i32 %2039 to i64
  %2041 = shl nuw nsw i64 %1938, %2040
  %2042 = trunc i64 %2041 to i32
  br label %2043

2043:                                             ; preds = %2038, %2035
  %2044 = phi i32 [ %2042, %2038 ], [ %1791, %2035 ]
  %2045 = shl i32 %2044, 1
  br label %Handler_0x1a30.exit6.i67

2046:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2047 = and i32 %848, 15
  %2048 = trunc nuw nsw i32 %2047 to i8
  switch i8 %2048, label %2051 [
    i8 0, label %Handler_0x1a30.exit6.i67
    i8 1, label %2049
  ]

2049:                                             ; preds = %2046
  %2050 = lshr i32 %1791, 1
  br label %Handler_0x1a30.exit6.i67

2051:                                             ; preds = %2046
  %2052 = add nsw i32 %2047, -1
  %2053 = zext nneg i32 %2052 to i64
  %2054 = lshr i64 %1938, %2053
  %2055 = lshr i64 %2054, 1
  %2056 = trunc nuw nsw i64 %2055 to i32
  br label %Handler_0x1a30.exit6.i67

2057:                                             ; preds = %Handler_0x1a30.exit5.i66
  unreachable

Handler_0x1a30.exit6.i67:                         ; preds = %2051, %2049, %2046, %2043, %2035, %2032, %2030, %2028, %2026, %2024, %2022
  %2058 = phi i32 [ %2050, %2049 ], [ %2023, %2022 ], [ %2025, %2024 ], [ %2027, %2026 ], [ %2029, %2028 ], [ %2031, %2030 ], [ %2034, %2032 ], [ %1791, %2035 ], [ %2045, %2043 ], [ %1791, %2046 ], [ %2056, %2051 ]
  store i32 %2058, ptr %391, align 1, !alias.scope !3402
  store i32 %533, ptr %393, align 1, !alias.scope !3405
  %2059 = load i64, ptr %402, align 1, !alias.scope !3408
  %2060 = load i32, ptr %403, align 1, !alias.scope !3411
  %2061 = trunc i32 %2060 to i16
  %2062 = getelementptr inbounds nuw i8, ptr %4, i64 %2059
  store i16 %2061, ptr %2062, align 1, !alias.scope !3414
  %2063 = load i32, ptr %174, align 1, !alias.scope !3417
  %2064 = icmp ult i32 %2063, %1195
  br i1 %2064, label %__block_stub_0.3.exit, label %inst_0x1dba.i7.i68

inst_0x1dba.i7.i68:                               ; preds = %Handler_0x1a30.exit6.i67
  tail call void @exit(i32 1) #15, !noalias !3420
  unreachable

__block_stub_0.3.exit:                            ; preds = %Handler_0x1a30.exit6.i67
  %2065 = load i64, ptr %66, align 1, !alias.scope !3423
  %2066 = load i32, ptr %413, align 1, !alias.scope !3426
  %2067 = trunc i32 %2066 to i16
  %2068 = getelementptr inbounds nuw i8, ptr %4, i64 %2065
  store i16 %2067, ptr %2068, align 1, !alias.scope !3429
  store i16 2, ptr %0, align 2, !alias.scope !2583
  store i16 7, ptr %1, align 2, !alias.scope !2583
  store i16 15, ptr %2, align 2, !alias.scope !2583
  store i16 4, ptr %3, align 2, !alias.scope !2583
  store i16 15, ptr %4, align 2, !alias.scope !2583
  %2069 = load i16, ptr %1149, align 1, !alias.scope !3432
  %2070 = zext i16 %2069 to i32
  store i32 %2070, ptr %10, align 1, !alias.scope !3435
  store i32 4, ptr %11, align 1, !alias.scope !3438
  %2071 = zext i32 %1940 to i64
  switch i64 %1156, label %2094 [
    i64 0, label %2095
    i64 1, label %2104
    i64 2, label %2113
    i64 3, label %2122
    i64 4, label %2131
    i64 5, label %2140
    i64 6, label %2072
    i64 7, label %2083
  ]

2072:                                             ; preds = %__block_stub_0.3.exit
  %2073 = and i32 %1152, 15
  %2074 = trunc nuw nsw i32 %2073 to i8
  switch i8 %2074, label %2075 [
    i8 0, label %2151
    i8 1, label %2080
  ]

2075:                                             ; preds = %2072
  %2076 = add nsw i32 %2073, -1
  %2077 = zext nneg i32 %2076 to i64
  %2078 = shl nuw nsw i64 %2071, %2077
  %2079 = trunc i64 %2078 to i32
  br label %2080

2080:                                             ; preds = %2075, %2072
  %2081 = phi i32 [ %2079, %2075 ], [ %1940, %2072 ]
  %2082 = shl i32 %2081, 1
  br label %2151

2083:                                             ; preds = %__block_stub_0.3.exit
  %2084 = and i32 %1152, 15
  %2085 = trunc nuw nsw i32 %2084 to i8
  switch i8 %2085, label %2088 [
    i8 0, label %2170
    i8 1, label %2086
  ]

2086:                                             ; preds = %2083
  %2087 = lshr i32 %1940, 1
  br label %2170

2088:                                             ; preds = %2083
  %2089 = add nsw i32 %2084, -1
  %2090 = zext nneg i32 %2089 to i64
  %2091 = lshr i64 %2071, %2090
  %2092 = lshr i64 %2091, 1
  %2093 = trunc nuw nsw i64 %2092 to i32
  br label %2170

2094:                                             ; preds = %__block_stub_0.3.exit
  unreachable

2095:                                             ; preds = %__block_stub_0.3.exit
  %2096 = add i32 %1940, %1152
  store i32 %2096, ptr %14, align 1, !alias.scope !3441
  store i32 %60, ptr %58, align 1, !alias.scope !3444
  %2097 = load i64, ptr %66, align 1, !alias.scope !3447
  %2098 = load i32, ptr %68, align 1, !alias.scope !3450
  %2099 = trunc i32 %2098 to i16
  %2100 = getelementptr inbounds nuw i8, ptr %4, i64 %2097
  store i16 %2099, ptr %2100, align 1, !alias.scope !3453
  store i32 0, ptr %72, align 1, !alias.scope !3456
  %2101 = load i16, ptr %414, align 1, !alias.scope !3459
  %2102 = zext i16 %2101 to i32
  store i32 %2102, ptr %127, align 1, !alias.scope !3462
  store i32 15, ptr %128, align 1, !alias.scope !3465
  store i32 %1011, ptr %129, align 1, !alias.scope !3468
  %2103 = add i32 %2021, %1012
  br label %Handler_0x1a30.exit1.i73

2104:                                             ; preds = %__block_stub_0.3.exit
  %2105 = sub i32 %1940, %1152
  store i32 %2105, ptr %14, align 1, !alias.scope !3441
  store i32 %60, ptr %58, align 1, !alias.scope !3444
  %2106 = load i64, ptr %66, align 1, !alias.scope !3447
  %2107 = load i32, ptr %68, align 1, !alias.scope !3450
  %2108 = trunc i32 %2107 to i16
  %2109 = getelementptr inbounds nuw i8, ptr %4, i64 %2106
  store i16 %2108, ptr %2109, align 1, !alias.scope !3453
  store i32 0, ptr %72, align 1, !alias.scope !3456
  %2110 = load i16, ptr %414, align 1, !alias.scope !3459
  %2111 = zext i16 %2110 to i32
  store i32 %2111, ptr %127, align 1, !alias.scope !3462
  store i32 15, ptr %128, align 1, !alias.scope !3465
  store i32 %1011, ptr %129, align 1, !alias.scope !3468
  %2112 = sub i32 %2021, %1012
  br label %Handler_0x1a30.exit1.i73

2113:                                             ; preds = %__block_stub_0.3.exit
  %2114 = and i32 %1940, %1152
  store i32 %2114, ptr %14, align 1, !alias.scope !3441
  store i32 %60, ptr %58, align 1, !alias.scope !3444
  %2115 = load i64, ptr %66, align 1, !alias.scope !3447
  %2116 = load i32, ptr %68, align 1, !alias.scope !3450
  %2117 = trunc i32 %2116 to i16
  %2118 = getelementptr inbounds nuw i8, ptr %4, i64 %2115
  store i16 %2117, ptr %2118, align 1, !alias.scope !3453
  store i32 0, ptr %72, align 1, !alias.scope !3456
  %2119 = load i16, ptr %414, align 1, !alias.scope !3459
  %2120 = zext i16 %2119 to i32
  store i32 %2120, ptr %127, align 1, !alias.scope !3462
  store i32 15, ptr %128, align 1, !alias.scope !3465
  store i32 %1011, ptr %129, align 1, !alias.scope !3468
  %2121 = and i32 %2021, %1012
  br label %Handler_0x1a30.exit1.i73

2122:                                             ; preds = %__block_stub_0.3.exit
  %2123 = or i32 %1940, %1152
  store i32 %2123, ptr %14, align 1, !alias.scope !3441
  store i32 %60, ptr %58, align 1, !alias.scope !3444
  %2124 = load i64, ptr %66, align 1, !alias.scope !3447
  %2125 = load i32, ptr %68, align 1, !alias.scope !3450
  %2126 = trunc i32 %2125 to i16
  %2127 = getelementptr inbounds nuw i8, ptr %4, i64 %2124
  store i16 %2126, ptr %2127, align 1, !alias.scope !3453
  store i32 0, ptr %72, align 1, !alias.scope !3456
  %2128 = load i16, ptr %414, align 1, !alias.scope !3459
  %2129 = zext i16 %2128 to i32
  store i32 %2129, ptr %127, align 1, !alias.scope !3462
  store i32 15, ptr %128, align 1, !alias.scope !3465
  store i32 %1011, ptr %129, align 1, !alias.scope !3468
  %2130 = or i32 %2021, %1012
  br label %Handler_0x1a30.exit1.i73

2131:                                             ; preds = %__block_stub_0.3.exit
  %2132 = xor i32 %1940, %1152
  store i32 %2132, ptr %14, align 1, !alias.scope !3441
  store i32 %60, ptr %58, align 1, !alias.scope !3444
  %2133 = load i64, ptr %66, align 1, !alias.scope !3447
  %2134 = load i32, ptr %68, align 1, !alias.scope !3450
  %2135 = trunc i32 %2134 to i16
  %2136 = getelementptr inbounds nuw i8, ptr %4, i64 %2133
  store i16 %2135, ptr %2136, align 1, !alias.scope !3453
  store i32 0, ptr %72, align 1, !alias.scope !3456
  %2137 = load i16, ptr %414, align 1, !alias.scope !3459
  %2138 = zext i16 %2137 to i32
  store i32 %2138, ptr %127, align 1, !alias.scope !3462
  store i32 15, ptr %128, align 1, !alias.scope !3465
  store i32 %1011, ptr %129, align 1, !alias.scope !3468
  %2139 = xor i32 %2021, %1012
  br label %Handler_0x1a30.exit1.i73

2140:                                             ; preds = %__block_stub_0.3.exit
  %2141 = and i32 %1940, 65535
  %2142 = xor i32 %2141, 65535
  store i32 %2142, ptr %14, align 1, !alias.scope !3441
  store i32 %60, ptr %58, align 1, !alias.scope !3444
  %2143 = load i64, ptr %66, align 1, !alias.scope !3447
  %2144 = load i32, ptr %68, align 1, !alias.scope !3450
  %2145 = trunc i32 %2144 to i16
  %2146 = getelementptr inbounds nuw i8, ptr %4, i64 %2143
  store i16 %2145, ptr %2146, align 1, !alias.scope !3453
  store i32 0, ptr %72, align 1, !alias.scope !3456
  %2147 = load i16, ptr %414, align 1, !alias.scope !3459
  %2148 = zext i16 %2147 to i32
  store i32 %2148, ptr %127, align 1, !alias.scope !3462
  store i32 15, ptr %128, align 1, !alias.scope !3465
  store i32 %1011, ptr %129, align 1, !alias.scope !3468
  %2149 = and i32 %2021, 65535
  %2150 = xor i32 %2149, 65535
  br label %Handler_0x1a30.exit1.i73

2151:                                             ; preds = %2072, %2080
  %2152 = phi i32 [ %1940, %2072 ], [ %2082, %2080 ]
  store i32 %2152, ptr %14, align 1, !alias.scope !3441
  store i32 %60, ptr %58, align 1, !alias.scope !3444
  %2153 = load i64, ptr %66, align 1, !alias.scope !3447
  %2154 = load i32, ptr %68, align 1, !alias.scope !3450
  %2155 = trunc i32 %2154 to i16
  %2156 = getelementptr inbounds nuw i8, ptr %4, i64 %2153
  store i16 %2155, ptr %2156, align 1, !alias.scope !3453
  store i32 0, ptr %72, align 1, !alias.scope !3456
  %2157 = load i16, ptr %414, align 1, !alias.scope !3459
  %2158 = zext i16 %2157 to i32
  store i32 %2158, ptr %127, align 1, !alias.scope !3462
  store i32 15, ptr %128, align 1, !alias.scope !3465
  store i32 %1011, ptr %129, align 1, !alias.scope !3468
  %2159 = and i32 %1012, 15
  %2160 = trunc nuw nsw i32 %2159 to i8
  switch i8 %2160, label %2161 [
    i8 0, label %Handler_0x1a30.exit1.i73
    i8 1, label %2167
  ]

2161:                                             ; preds = %2151
  %2162 = zext i32 %2021 to i64
  %2163 = add nsw i32 %2159, -1
  %2164 = zext nneg i32 %2163 to i64
  %2165 = shl nuw nsw i64 %2162, %2164
  %2166 = trunc i64 %2165 to i32
  br label %2167

2167:                                             ; preds = %2161, %2151
  %2168 = phi i32 [ %2166, %2161 ], [ %2021, %2151 ]
  %2169 = shl i32 %2168, 1
  br label %Handler_0x1a30.exit1.i73

2170:                                             ; preds = %2083, %2086, %2088
  %2171 = phi i32 [ %2093, %2088 ], [ %1940, %2083 ], [ %2087, %2086 ]
  store i32 %2171, ptr %14, align 1, !alias.scope !3441
  store i32 %60, ptr %58, align 1, !alias.scope !3444
  %2172 = load i64, ptr %66, align 1, !alias.scope !3447
  %2173 = load i32, ptr %68, align 1, !alias.scope !3450
  %2174 = trunc i32 %2173 to i16
  %2175 = getelementptr inbounds nuw i8, ptr %4, i64 %2172
  store i16 %2174, ptr %2175, align 1, !alias.scope !3453
  store i32 0, ptr %72, align 1, !alias.scope !3456
  %2176 = load i16, ptr %414, align 1, !alias.scope !3459
  %2177 = zext i16 %2176 to i32
  store i32 %2177, ptr %127, align 1, !alias.scope !3462
  store i32 15, ptr %128, align 1, !alias.scope !3465
  store i32 %1011, ptr %129, align 1, !alias.scope !3468
  %2178 = and i32 %1012, 15
  %2179 = trunc nuw nsw i32 %2178 to i8
  switch i8 %2179, label %2182 [
    i8 0, label %Handler_0x1a30.exit1.i73
    i8 1, label %2180
  ]

2180:                                             ; preds = %2170
  %2181 = lshr i32 %2021, 1
  br label %Handler_0x1a30.exit1.i73

2182:                                             ; preds = %2170
  %2183 = zext i32 %2021 to i64
  %2184 = add nsw i32 %2178, -1
  %2185 = zext nneg i32 %2184 to i64
  %2186 = lshr i64 %2183, %2185
  %2187 = lshr i64 %2186, 1
  %2188 = trunc nuw nsw i64 %2187 to i32
  br label %Handler_0x1a30.exit1.i73

Handler_0x1a30.exit1.i73:                         ; preds = %2182, %2180, %2170, %2167, %2151, %2140, %2131, %2122, %2113, %2104, %2095
  %2189 = phi i32 [ %2177, %2180 ], [ %2102, %2095 ], [ %2111, %2104 ], [ %2120, %2113 ], [ %2129, %2122 ], [ %2138, %2131 ], [ %2148, %2140 ], [ %2158, %2151 ], [ %2158, %2167 ], [ %2177, %2170 ], [ %2177, %2182 ]
  %2190 = phi i32 [ %2171, %2180 ], [ %2096, %2095 ], [ %2105, %2104 ], [ %2114, %2113 ], [ %2123, %2122 ], [ %2132, %2131 ], [ %2142, %2140 ], [ %2152, %2151 ], [ %2152, %2167 ], [ %2171, %2170 ], [ %2171, %2182 ]
  %2191 = phi i32 [ %2181, %2180 ], [ %2103, %2095 ], [ %2112, %2104 ], [ %2121, %2113 ], [ %2130, %2122 ], [ %2139, %2131 ], [ %2150, %2140 ], [ %2021, %2151 ], [ %2169, %2167 ], [ %2021, %2170 ], [ %2188, %2182 ]
  store i32 %2191, ptr %134, align 1, !alias.scope !3471
  store i32 %75, ptr %73, align 1, !alias.scope !3474
  %2192 = load i32, ptr %178, align 1, !alias.scope !3477
  %2193 = icmp ult i32 %2063, %2192
  br i1 %2193, label %__block_stub_0.20.exit, label %inst_0x1dba.i2.i74

inst_0x1dba.i2.i74:                               ; preds = %Handler_0x1a30.exit1.i73
  tail call void @exit(i32 1) #15
  unreachable

__block_stub_0.20.exit:                           ; preds = %Handler_0x1a30.exit1.i73
  %2194 = zext nneg i32 %1939 to i64
  %2195 = load i64, ptr %185, align 1, !alias.scope !3480
  %2196 = getelementptr i8, ptr %4, i64 %2195
  %2197 = getelementptr i8, ptr %2196, i64 %2194
  %2198 = load i8, ptr %2197, align 1, !alias.scope !3483
  %2199 = zext i8 %2198 to i32
  store i32 %2199, ptr %191, align 1, !alias.scope !3486
  %2200 = load i32, ptr %326, align 1, !alias.scope !3489
  %2201 = and i32 %2200, 255
  %2202 = load i16, ptr %329, align 1, !alias.scope !3492
  %2203 = icmp eq i16 %2202, 0
  %2204 = zext i1 %2203 to i8
  store i8 %2204, ptr %333, align 1, !alias.scope !3495
  %2205 = load i32, ptr %329, align 1, !alias.scope !3498
  %2206 = lshr i32 %2205, 15
  %2207 = trunc i32 %2206 to i8
  %2208 = and i8 %2207, 1
  store i8 %2208, ptr %338, align 1, !alias.scope !3501
  store i32 %2201, ptr %326, align 1, !alias.scope !3504
  %2209 = load i32, ptr %339, align 1, !alias.scope !3507
  %2210 = trunc i32 %2209 to i16
  store i16 %2210, ptr %415, align 1, !alias.scope !3510
  %2211 = load i16, ptr %1149, align 1, !alias.scope !3513
  %2212 = zext i16 %2211 to i32
  store i32 %2212, ptr %10, align 1, !alias.scope !3516
  %2213 = zext i32 %2190 to i64
  switch i64 %1156, label %2250 [
    i64 0, label %2251
    i64 1, label %2261
    i64 2, label %2271
    i64 3, label %2280
    i64 4, label %2289
    i64 5, label %2297
    i64 6, label %2214
    i64 7, label %2232
  ]

2214:                                             ; preds = %__block_stub_0.20.exit
  %2215 = and i32 %1152, 15
  %2216 = trunc nuw nsw i32 %2215 to i8
  switch i8 %2216, label %2306 [
    i8 0, label %.thread
    i8 1, label %.thread186
  ]

.thread186:                                       ; preds = %2214
  %2217 = shl i32 %2190, 1
  %2218 = load i64, ptr %66, align 1, !alias.scope !3519
  %2219 = load i32, ptr %68, align 1, !alias.scope !3522
  %2220 = trunc i32 %2219 to i16
  %2221 = getelementptr inbounds nuw i8, ptr %4, i64 %2218
  store i16 %2220, ptr %2221, align 1, !alias.scope !3525
  store i32 %75, ptr %73, align 1, !alias.scope !3528
  %2222 = load i32, ptr %76, align 1, !alias.scope !3531
  store i16 3, ptr %0, align 2, !alias.scope !2583
  store i16 8, ptr %1, align 2, !alias.scope !2583
  %2223 = load i16, ptr %1149, align 1, !alias.scope !3534
  %2224 = zext i16 %2223 to i32
  store i32 %2224, ptr %10, align 1, !alias.scope !3537
  br label %2320

.thread:                                          ; preds = %2214
  %2225 = load i64, ptr %66, align 1, !alias.scope !3519
  %2226 = load i32, ptr %68, align 1, !alias.scope !3522
  %2227 = trunc i32 %2226 to i16
  %2228 = getelementptr inbounds nuw i8, ptr %4, i64 %2225
  store i16 %2227, ptr %2228, align 1, !alias.scope !3525
  store i32 %75, ptr %73, align 1, !alias.scope !3528
  %2229 = load i32, ptr %76, align 1, !alias.scope !3531
  store i16 3, ptr %0, align 2, !alias.scope !2583
  store i16 8, ptr %1, align 2, !alias.scope !2583
  %2230 = load i16, ptr %1149, align 1, !alias.scope !3534
  %2231 = zext i16 %2230 to i32
  store i32 %2231, ptr %10, align 1, !alias.scope !3537
  br label %Handler_0x1d90.exit.i81

2232:                                             ; preds = %__block_stub_0.20.exit
  %2233 = and i32 %1152, 15
  %2234 = trunc nuw nsw i32 %2233 to i8
  switch i8 %2234, label %2324 [
    i8 0, label %.thread187
    i8 1, label %.thread189
  ]

.thread187:                                       ; preds = %2232
  %2235 = load i64, ptr %66, align 1, !alias.scope !3519
  %2236 = load i32, ptr %68, align 1, !alias.scope !3522
  %2237 = trunc i32 %2236 to i16
  %2238 = getelementptr inbounds nuw i8, ptr %4, i64 %2235
  store i16 %2237, ptr %2238, align 1, !alias.scope !3525
  store i32 %75, ptr %73, align 1, !alias.scope !3528
  %2239 = load i32, ptr %76, align 1, !alias.scope !3531
  store i16 3, ptr %0, align 2, !alias.scope !2583
  store i16 8, ptr %1, align 2, !alias.scope !2583
  %2240 = load i16, ptr %1149, align 1, !alias.scope !3534
  %2241 = zext i16 %2240 to i32
  store i32 %2241, ptr %10, align 1, !alias.scope !3537
  br label %Handler_0x1d90.exit.i81

.thread189:                                       ; preds = %2232
  %2242 = lshr i32 %2190, 2
  %2243 = load i64, ptr %66, align 1, !alias.scope !3519
  %2244 = load i32, ptr %68, align 1, !alias.scope !3522
  %2245 = trunc i32 %2244 to i16
  %2246 = getelementptr inbounds nuw i8, ptr %4, i64 %2243
  store i16 %2245, ptr %2246, align 1, !alias.scope !3525
  store i32 %75, ptr %73, align 1, !alias.scope !3528
  %2247 = load i32, ptr %76, align 1, !alias.scope !3531
  store i16 3, ptr %0, align 2, !alias.scope !2583
  store i16 8, ptr %1, align 2, !alias.scope !2583
  %2248 = load i16, ptr %1149, align 1, !alias.scope !3534
  %2249 = zext i16 %2248 to i32
  store i32 %2249, ptr %10, align 1, !alias.scope !3537
  br label %Handler_0x1d90.exit.i81

2250:                                             ; preds = %__block_stub_0.20.exit
  unreachable

2251:                                             ; preds = %__block_stub_0.20.exit
  %2252 = load i64, ptr %66, align 1, !alias.scope !3519
  %2253 = load i32, ptr %68, align 1, !alias.scope !3522
  %2254 = trunc i32 %2253 to i16
  %2255 = getelementptr inbounds nuw i8, ptr %4, i64 %2252
  store i16 %2254, ptr %2255, align 1, !alias.scope !3525
  %2256 = load i32, ptr %76, align 1, !alias.scope !3531
  store i16 3, ptr %0, align 2, !alias.scope !2583
  store i16 8, ptr %1, align 2, !alias.scope !2583
  %2257 = load i16, ptr %1149, align 1, !alias.scope !3534
  %2258 = zext i16 %2257 to i32
  store i32 %2258, ptr %10, align 1, !alias.scope !3537
  %2259 = shl i32 %1152, 1
  %2260 = add i32 %2190, %2259
  br label %Handler_0x1d90.exit.i81

2261:                                             ; preds = %__block_stub_0.20.exit
  %2262 = load i64, ptr %66, align 1, !alias.scope !3519
  %2263 = load i32, ptr %68, align 1, !alias.scope !3522
  %2264 = trunc i32 %2263 to i16
  %2265 = getelementptr inbounds nuw i8, ptr %4, i64 %2262
  store i16 %2264, ptr %2265, align 1, !alias.scope !3525
  store i32 %75, ptr %73, align 1, !alias.scope !3528
  %2266 = load i32, ptr %76, align 1, !alias.scope !3531
  store i16 3, ptr %0, align 2, !alias.scope !2583
  store i16 8, ptr %1, align 2, !alias.scope !2583
  %2267 = load i16, ptr %1149, align 1, !alias.scope !3534
  %2268 = zext i16 %2267 to i32
  store i32 %2268, ptr %10, align 1, !alias.scope !3537
  %2269 = shl i32 %1152, 1
  %2270 = sub i32 %2190, %2269
  br label %Handler_0x1d90.exit.i81

2271:                                             ; preds = %__block_stub_0.20.exit
  %2272 = and i32 %2190, %1152
  %2273 = load i64, ptr %66, align 1, !alias.scope !3519
  %2274 = load i32, ptr %68, align 1, !alias.scope !3522
  %2275 = trunc i32 %2274 to i16
  %2276 = getelementptr inbounds nuw i8, ptr %4, i64 %2273
  store i16 %2275, ptr %2276, align 1, !alias.scope !3525
  store i32 %75, ptr %73, align 1, !alias.scope !3528
  %2277 = load i32, ptr %76, align 1, !alias.scope !3531
  store i16 3, ptr %0, align 2, !alias.scope !2583
  store i16 8, ptr %1, align 2, !alias.scope !2583
  %2278 = load i16, ptr %1149, align 1, !alias.scope !3534
  %2279 = zext i16 %2278 to i32
  store i32 %2279, ptr %10, align 1, !alias.scope !3537
  br label %Handler_0x1d90.exit.i81

2280:                                             ; preds = %__block_stub_0.20.exit
  %2281 = or i32 %2190, %1152
  %2282 = load i64, ptr %66, align 1, !alias.scope !3519
  %2283 = load i32, ptr %68, align 1, !alias.scope !3522
  %2284 = trunc i32 %2283 to i16
  %2285 = getelementptr inbounds nuw i8, ptr %4, i64 %2282
  store i16 %2284, ptr %2285, align 1, !alias.scope !3525
  store i32 %75, ptr %73, align 1, !alias.scope !3528
  %2286 = load i32, ptr %76, align 1, !alias.scope !3531
  store i16 3, ptr %0, align 2, !alias.scope !2583
  store i16 8, ptr %1, align 2, !alias.scope !2583
  %2287 = load i16, ptr %1149, align 1, !alias.scope !3534
  %2288 = zext i16 %2287 to i32
  store i32 %2288, ptr %10, align 1, !alias.scope !3537
  br label %Handler_0x1d90.exit.i81

2289:                                             ; preds = %__block_stub_0.20.exit
  %2290 = load i64, ptr %66, align 1, !alias.scope !3519
  %2291 = load i32, ptr %68, align 1, !alias.scope !3522
  %2292 = trunc i32 %2291 to i16
  %2293 = getelementptr inbounds nuw i8, ptr %4, i64 %2290
  store i16 %2292, ptr %2293, align 1, !alias.scope !3525
  store i32 %75, ptr %73, align 1, !alias.scope !3528
  %2294 = load i32, ptr %76, align 1, !alias.scope !3531
  store i16 3, ptr %0, align 2, !alias.scope !2583
  store i16 8, ptr %1, align 2, !alias.scope !2583
  %2295 = load i16, ptr %1149, align 1, !alias.scope !3534
  %2296 = zext i16 %2295 to i32
  store i32 %2296, ptr %10, align 1, !alias.scope !3537
  br label %Handler_0x1d90.exit.i81

2297:                                             ; preds = %__block_stub_0.20.exit
  %2298 = and i32 %2190, 65535
  %2299 = load i64, ptr %66, align 1, !alias.scope !3519
  %2300 = load i32, ptr %68, align 1, !alias.scope !3522
  %2301 = trunc i32 %2300 to i16
  %2302 = getelementptr inbounds nuw i8, ptr %4, i64 %2299
  store i16 %2301, ptr %2302, align 1, !alias.scope !3525
  store i32 %75, ptr %73, align 1, !alias.scope !3528
  %2303 = load i32, ptr %76, align 1, !alias.scope !3531
  store i16 3, ptr %0, align 2, !alias.scope !2583
  store i16 8, ptr %1, align 2, !alias.scope !2583
  %2304 = load i16, ptr %1149, align 1, !alias.scope !3534
  %2305 = zext i16 %2304 to i32
  store i32 %2305, ptr %10, align 1, !alias.scope !3537
  br label %Handler_0x1d90.exit.i81

2306:                                             ; preds = %2214
  %2307 = add nsw i32 %2215, -1
  %2308 = zext nneg i32 %2307 to i64
  %2309 = shl nuw nsw i64 %2213, %2308
  %2310 = shl nuw i64 %2309, 1
  %2311 = load i64, ptr %66, align 1, !alias.scope !3519
  %2312 = load i32, ptr %68, align 1, !alias.scope !3522
  %2313 = trunc i32 %2312 to i16
  %2314 = getelementptr inbounds nuw i8, ptr %4, i64 %2311
  store i16 %2313, ptr %2314, align 1, !alias.scope !3525
  store i32 %75, ptr %73, align 1, !alias.scope !3528
  %2315 = load i32, ptr %76, align 1, !alias.scope !3531
  store i16 3, ptr %0, align 2, !alias.scope !2583
  store i16 8, ptr %1, align 2, !alias.scope !2583
  %2316 = load i16, ptr %1149, align 1, !alias.scope !3534
  %2317 = zext i16 %2316 to i32
  store i32 %2317, ptr %10, align 1, !alias.scope !3537
  %2318 = shl i64 %2310, %2308
  %2319 = trunc i64 %2318 to i32
  br label %2320

2320:                                             ; preds = %.thread186, %2306
  %2321 = phi i32 [ %2315, %2306 ], [ %2222, %.thread186 ]
  %2322 = phi i32 [ %2319, %2306 ], [ %2217, %.thread186 ]
  %2323 = shl i32 %2322, 1
  br label %Handler_0x1d90.exit.i81

2324:                                             ; preds = %2232
  %2325 = add nsw i32 %2233, -1
  %2326 = zext nneg i32 %2325 to i64
  %2327 = lshr i64 %2213, %2326
  %2328 = lshr i64 %2327, 1
  %2329 = load i64, ptr %66, align 1, !alias.scope !3519
  %2330 = load i32, ptr %68, align 1, !alias.scope !3522
  %2331 = trunc i32 %2330 to i16
  %2332 = getelementptr inbounds nuw i8, ptr %4, i64 %2329
  store i16 %2331, ptr %2332, align 1, !alias.scope !3525
  store i32 %75, ptr %73, align 1, !alias.scope !3528
  %2333 = load i32, ptr %76, align 1, !alias.scope !3531
  store i16 3, ptr %0, align 2, !alias.scope !2583
  store i16 8, ptr %1, align 2, !alias.scope !2583
  %2334 = load i16, ptr %1149, align 1, !alias.scope !3534
  %2335 = zext i16 %2334 to i32
  store i32 %2335, ptr %10, align 1, !alias.scope !3537
  %2336 = lshr i64 %2328, %2326
  %2337 = lshr i64 %2336, 1
  %2338 = trunc nuw nsw i64 %2337 to i32
  br label %Handler_0x1d90.exit.i81

Handler_0x1d90.exit.i81:                          ; preds = %.thread187, %.thread, %2251, %2261, %2271, %2280, %2289, %2297, %2320, %.thread189, %2324
  %2339 = phi i32 [ %2247, %.thread189 ], [ %2256, %2251 ], [ %2266, %2261 ], [ %2277, %2271 ], [ %2286, %2280 ], [ %2294, %2289 ], [ %2303, %2297 ], [ %2239, %.thread187 ], [ %2321, %2320 ], [ %2229, %.thread ], [ %2333, %2324 ]
  %2340 = phi i32 [ %2242, %.thread189 ], [ %2260, %2251 ], [ %2270, %2261 ], [ %2272, %2271 ], [ %2281, %2280 ], [ %2190, %2289 ], [ %2298, %2297 ], [ %2190, %.thread187 ], [ %2323, %2320 ], [ %2190, %.thread ], [ %2338, %2324 ]
  %2341 = trunc i32 %2339 to i16
  %2342 = load i64, ptr %66, align 1, !alias.scope !3540
  %2343 = load i32, ptr %68, align 1, !alias.scope !3543
  %2344 = trunc i32 %2343 to i16
  %2345 = getelementptr inbounds nuw i8, ptr %4, i64 %2342
  store i16 %2344, ptr %2345, align 1, !alias.scope !3546
  %2346 = load i16, ptr %417, align 1, !alias.scope !3549
  %2347 = zext i16 %2346 to i32
  %2348 = load i32, ptr %132, align 1, !alias.scope !3552
  %2349 = zext i32 %2191 to i64
  %2350 = load i64, ptr %418, align 1, !alias.scope !3555
  %2351 = add i64 %2350, -6368
  %2352 = tail call i64 @llvm.fshl.i64(i64 %2351, i64 %2351, i64 60)
  switch i64 %2352, label %2388 [
    i64 0, label %2353
    i64 1, label %2355
    i64 2, label %2357
    i64 3, label %2359
    i64 4, label %2361
    i64 5, label %2363
    i64 6, label %2366
    i64 7, label %2377
  ]

2353:                                             ; preds = %Handler_0x1d90.exit.i81
  %2354 = add i32 %2348, %2191
  br label %__block_stub_0.18.exit

2355:                                             ; preds = %Handler_0x1d90.exit.i81
  %2356 = sub i32 %2191, %2348
  br label %__block_stub_0.18.exit

2357:                                             ; preds = %Handler_0x1d90.exit.i81
  %2358 = and i32 %2348, %2191
  br label %__block_stub_0.18.exit

2359:                                             ; preds = %Handler_0x1d90.exit.i81
  %2360 = or i32 %2348, %2191
  br label %__block_stub_0.18.exit

2361:                                             ; preds = %Handler_0x1d90.exit.i81
  %2362 = xor i32 %2348, %2191
  br label %__block_stub_0.18.exit

2363:                                             ; preds = %Handler_0x1d90.exit.i81
  %2364 = and i32 %2191, 65535
  %2365 = xor i32 %2364, 65535
  br label %__block_stub_0.18.exit

2366:                                             ; preds = %Handler_0x1d90.exit.i81
  %2367 = and i32 %2348, 15
  %2368 = trunc nuw nsw i32 %2367 to i8
  switch i8 %2368, label %2369 [
    i8 0, label %__block_stub_0.18.exit
    i8 1, label %2374
  ]

2369:                                             ; preds = %2366
  %2370 = add nsw i32 %2367, -1
  %2371 = zext nneg i32 %2370 to i64
  %2372 = shl nuw nsw i64 %2349, %2371
  %2373 = trunc i64 %2372 to i32
  br label %2374

2374:                                             ; preds = %2369, %2366
  %2375 = phi i32 [ %2373, %2369 ], [ %2191, %2366 ]
  %2376 = shl i32 %2375, 1
  br label %__block_stub_0.18.exit

2377:                                             ; preds = %Handler_0x1d90.exit.i81
  %2378 = and i32 %2348, 15
  %2379 = trunc nuw nsw i32 %2378 to i8
  switch i8 %2379, label %2382 [
    i8 0, label %__block_stub_0.18.exit
    i8 1, label %2380
  ]

2380:                                             ; preds = %2377
  %2381 = lshr i32 %2191, 1
  br label %__block_stub_0.18.exit

2382:                                             ; preds = %2377
  %2383 = add nsw i32 %2378, -1
  %2384 = zext nneg i32 %2383 to i64
  %2385 = lshr i64 %2349, %2384
  %2386 = lshr i64 %2385, 1
  %2387 = trunc nuw nsw i64 %2386 to i32
  br label %__block_stub_0.18.exit

2388:                                             ; preds = %Handler_0x1d90.exit.i81
  unreachable

__block_stub_0.18.exit:                           ; preds = %2353, %2355, %2357, %2359, %2361, %2363, %2366, %2374, %2377, %2380, %2382
  %2389 = phi i32 [ %2381, %2380 ], [ %2354, %2353 ], [ %2356, %2355 ], [ %2358, %2357 ], [ %2360, %2359 ], [ %2362, %2361 ], [ %2365, %2363 ], [ %2191, %2366 ], [ %2376, %2374 ], [ %2191, %2377 ], [ %2387, %2382 ]
  %2390 = load i32, ptr %407, align 1
  %2391 = lshr i32 %2390, 15
  %2392 = trunc i32 %2391 to i8
  %2393 = and i8 %2392, 1
  %2394 = lshr i32 %2390, 16
  %2395 = trunc i32 %2394 to i8
  %2396 = and i8 %2395, 1
  store i16 %2341, ptr %416, align 1, !alias.scope !3558
  %2397 = load i16, ptr %1149, align 1, !alias.scope !3561
  %2398 = zext i16 %2397 to i32
  store i32 %2398, ptr %10, align 1, !alias.scope !3564
  %2399 = zext i32 %2340 to i64
  switch i64 %1156, label %2435 [
    i64 0, label %2400
    i64 1, label %2402
    i64 2, label %2404
    i64 3, label %2406
    i64 4, label %2408
    i64 5, label %2410
    i64 6, label %2413
    i64 7, label %2424
  ]

2400:                                             ; preds = %__block_stub_0.18.exit
  %2401 = add i32 %2340, %1152
  br label %Handler_0x1d90.exit.i85

2402:                                             ; preds = %__block_stub_0.18.exit
  %2403 = sub i32 %2340, %1152
  br label %Handler_0x1d90.exit.i85

2404:                                             ; preds = %__block_stub_0.18.exit
  %2405 = and i32 %2340, %1152
  br label %Handler_0x1d90.exit.i85

2406:                                             ; preds = %__block_stub_0.18.exit
  %2407 = or i32 %2340, %1152
  br label %Handler_0x1d90.exit.i85

2408:                                             ; preds = %__block_stub_0.18.exit
  %2409 = xor i32 %2340, %1152
  br label %Handler_0x1d90.exit.i85

2410:                                             ; preds = %__block_stub_0.18.exit
  %2411 = and i32 %2340, 65535
  %2412 = xor i32 %2411, 65535
  br label %Handler_0x1d90.exit.i85

2413:                                             ; preds = %__block_stub_0.18.exit
  %2414 = and i32 %1152, 15
  %2415 = trunc nuw nsw i32 %2414 to i8
  switch i8 %2415, label %2416 [
    i8 0, label %Handler_0x1d90.exit.i85
    i8 1, label %2421
  ]

2416:                                             ; preds = %2413
  %2417 = add nsw i32 %2414, -1
  %2418 = zext nneg i32 %2417 to i64
  %2419 = shl nuw nsw i64 %2399, %2418
  %2420 = trunc i64 %2419 to i32
  br label %2421

2421:                                             ; preds = %2416, %2413
  %2422 = phi i32 [ %2420, %2416 ], [ %2340, %2413 ]
  %2423 = shl i32 %2422, 1
  br label %Handler_0x1d90.exit.i85

2424:                                             ; preds = %__block_stub_0.18.exit
  %2425 = and i32 %1152, 15
  %2426 = trunc nuw nsw i32 %2425 to i8
  switch i8 %2426, label %2429 [
    i8 0, label %Handler_0x1d90.exit.i85
    i8 1, label %2427
  ]

2427:                                             ; preds = %2424
  %2428 = lshr i32 %2340, 1
  br label %Handler_0x1d90.exit.i85

2429:                                             ; preds = %2424
  %2430 = add nsw i32 %2425, -1
  %2431 = zext nneg i32 %2430 to i64
  %2432 = lshr i64 %2399, %2431
  %2433 = lshr i64 %2432, 1
  %2434 = trunc nuw nsw i64 %2433 to i32
  br label %Handler_0x1d90.exit.i85

2435:                                             ; preds = %__block_stub_0.18.exit
  unreachable

Handler_0x1d90.exit.i85:                          ; preds = %2400, %2402, %2404, %2406, %2408, %2410, %2413, %2421, %2424, %2427, %2429
  %2436 = phi i32 [ %2428, %2427 ], [ %2401, %2400 ], [ %2403, %2402 ], [ %2405, %2404 ], [ %2407, %2406 ], [ %2409, %2408 ], [ %2412, %2410 ], [ %2340, %2413 ], [ %2423, %2421 ], [ %2340, %2424 ], [ %2434, %2429 ]
  store i32 %2436, ptr %14, align 1, !alias.scope !3567
  store i32 %60, ptr %58, align 1, !alias.scope !3570
  %2437 = load i64, ptr %66, align 1, !alias.scope !3573
  %2438 = load i32, ptr %68, align 1, !alias.scope !3576
  %2439 = trunc i32 %2438 to i16
  %2440 = getelementptr inbounds nuw i8, ptr %4, i64 %2437
  store i16 %2439, ptr %2440, align 1, !alias.scope !3579
  store i32 0, ptr %72, align 1, !alias.scope !3582
  %2441 = load i16, ptr %419, align 1, !alias.scope !3585
  %2442 = zext i16 %2441 to i32
  store i32 %2442, ptr %127, align 1, !alias.scope !3588
  store i32 0, ptr %128, align 1, !alias.scope !3591
  store i32 %2347, ptr %409, align 1, !alias.scope !3594
  store i32 %1011, ptr %129, align 1, !alias.scope !3597
  %2443 = zext i32 %2389 to i64
  %2444 = load i64, ptr %410, align 1, !alias.scope !3600
  %2445 = add i64 %2444, -6368
  %2446 = tail call i64 @llvm.fshl.i64(i64 %2445, i64 %2445, i64 60)
  switch i64 %2446, label %2482 [
    i64 0, label %2447
    i64 1, label %2449
    i64 2, label %2451
    i64 3, label %2453
    i64 4, label %2455
    i64 5, label %2457
    i64 6, label %2460
    i64 7, label %2471
  ]

2447:                                             ; preds = %Handler_0x1d90.exit.i85
  %2448 = add i32 %2389, %2348
  br label %__block_stub_0.17.exit

2449:                                             ; preds = %Handler_0x1d90.exit.i85
  %2450 = sub i32 %2389, %2348
  br label %__block_stub_0.17.exit

2451:                                             ; preds = %Handler_0x1d90.exit.i85
  %2452 = and i32 %2389, %2348
  br label %__block_stub_0.17.exit

2453:                                             ; preds = %Handler_0x1d90.exit.i85
  %2454 = or i32 %2389, %2348
  br label %__block_stub_0.17.exit

2455:                                             ; preds = %Handler_0x1d90.exit.i85
  %2456 = xor i32 %2389, %2348
  br label %__block_stub_0.17.exit

2457:                                             ; preds = %Handler_0x1d90.exit.i85
  %2458 = and i32 %2389, 65535
  %2459 = xor i32 %2458, 65535
  br label %__block_stub_0.17.exit

2460:                                             ; preds = %Handler_0x1d90.exit.i85
  %2461 = and i32 %2348, 15
  %2462 = trunc nuw nsw i32 %2461 to i8
  switch i8 %2462, label %2463 [
    i8 0, label %__block_stub_0.17.exit
    i8 1, label %2468
  ]

2463:                                             ; preds = %2460
  %2464 = add nsw i32 %2461, -1
  %2465 = zext nneg i32 %2464 to i64
  %2466 = shl nuw nsw i64 %2443, %2465
  %2467 = trunc i64 %2466 to i32
  br label %2468

2468:                                             ; preds = %2463, %2460
  %2469 = phi i32 [ %2467, %2463 ], [ %2389, %2460 ]
  %2470 = shl i32 %2469, 1
  br label %__block_stub_0.17.exit

2471:                                             ; preds = %Handler_0x1d90.exit.i85
  %2472 = and i32 %2348, 15
  %2473 = trunc nuw nsw i32 %2472 to i8
  switch i8 %2473, label %2476 [
    i8 0, label %__block_stub_0.17.exit
    i8 1, label %2474
  ]

2474:                                             ; preds = %2471
  %2475 = lshr i32 %2389, 1
  br label %__block_stub_0.17.exit

2476:                                             ; preds = %2471
  %2477 = add nsw i32 %2472, -1
  %2478 = zext nneg i32 %2477 to i64
  %2479 = lshr i64 %2443, %2478
  %2480 = lshr i64 %2479, 1
  %2481 = trunc nuw nsw i64 %2480 to i32
  br label %__block_stub_0.17.exit

2482:                                             ; preds = %Handler_0x1d90.exit.i85
  unreachable

__block_stub_0.17.exit:                           ; preds = %2447, %2449, %2451, %2453, %2455, %2457, %2460, %2468, %2471, %2474, %2476
  %2483 = phi i32 [ %2475, %2474 ], [ %2448, %2447 ], [ %2450, %2449 ], [ %2452, %2451 ], [ %2454, %2453 ], [ %2456, %2455 ], [ %2459, %2457 ], [ %2389, %2460 ], [ %2470, %2468 ], [ %2389, %2471 ], [ %2481, %2476 ]
  store i32 %2483, ptr %134, align 1, !alias.scope !3603
  %2484 = and i32 %2390, 65535
  %2485 = icmp eq i32 %2484, 0
  %2486 = zext i1 %2485 to i8
  store i8 %2486, ptr %333, align 1, !alias.scope !3606
  store i8 %2393, ptr %338, align 1, !alias.scope !3609
  store i8 %2396, ptr %408, align 1, !alias.scope !3612
  store i32 %75, ptr %73, align 1, !alias.scope !3615
  store i16 %2341, ptr %415, align 1, !alias.scope !3618
  store i16 255, ptr %2, align 2, !alias.scope !2583
  store i16 2, ptr %3, align 2, !alias.scope !2583
  store i16 27, ptr %4, align 2, !alias.scope !2583
  %2487 = load i64, ptr %5, align 1, !alias.scope !3621
  %2488 = getelementptr inbounds nuw i8, ptr %4, i64 %2487
  %2489 = load i16, ptr %2488, align 1, !alias.scope !3624
  %2490 = zext i16 %2489 to i32
  store i32 %2490, ptr %10, align 1, !alias.scope !3627
  store i32 2, ptr %11, align 1, !alias.scope !3630
  %2491 = load i32, ptr %12, align 1, !alias.scope !3633
  %2492 = zext i32 %2436 to i64
  %2493 = load i64, ptr %17, align 1, !alias.scope !3636
  %2494 = add i64 %2493, -6368
  %2495 = tail call i64 @llvm.fshl.i64(i64 %2494, i64 %2494, i64 60)
  switch i64 %2495, label %2531 [
    i64 0, label %2496
    i64 1, label %2498
    i64 2, label %2500
    i64 3, label %2502
    i64 4, label %2504
    i64 5, label %2506
    i64 6, label %2509
    i64 7, label %2520
  ]

2496:                                             ; preds = %__block_stub_0.17.exit
  %2497 = add i32 %2491, %2436
  br label %Handler_0x1a30.exit.i88

2498:                                             ; preds = %__block_stub_0.17.exit
  %2499 = sub i32 %2436, %2491
  br label %Handler_0x1a30.exit.i88

2500:                                             ; preds = %__block_stub_0.17.exit
  %2501 = and i32 %2491, %2436
  br label %Handler_0x1a30.exit.i88

2502:                                             ; preds = %__block_stub_0.17.exit
  %2503 = or i32 %2491, %2436
  br label %Handler_0x1a30.exit.i88

2504:                                             ; preds = %__block_stub_0.17.exit
  %2505 = xor i32 %2491, %2436
  br label %Handler_0x1a30.exit.i88

2506:                                             ; preds = %__block_stub_0.17.exit
  %2507 = and i32 %2436, 65535
  %2508 = xor i32 %2507, 65535
  br label %Handler_0x1a30.exit.i88

2509:                                             ; preds = %__block_stub_0.17.exit
  %2510 = and i32 %2491, 15
  %2511 = trunc nuw nsw i32 %2510 to i8
  switch i8 %2511, label %2512 [
    i8 0, label %Handler_0x1a30.exit.i88
    i8 1, label %2517
  ]

2512:                                             ; preds = %2509
  %2513 = add nsw i32 %2510, -1
  %2514 = zext nneg i32 %2513 to i64
  %2515 = shl nuw nsw i64 %2492, %2514
  %2516 = trunc i64 %2515 to i32
  br label %2517

2517:                                             ; preds = %2512, %2509
  %2518 = phi i32 [ %2516, %2512 ], [ %2436, %2509 ]
  %2519 = shl i32 %2518, 1
  br label %Handler_0x1a30.exit.i88

2520:                                             ; preds = %__block_stub_0.17.exit
  %2521 = and i32 %2491, 15
  %2522 = trunc nuw nsw i32 %2521 to i8
  switch i8 %2522, label %2525 [
    i8 0, label %Handler_0x1a30.exit.i88
    i8 1, label %2523
  ]

2523:                                             ; preds = %2520
  %2524 = lshr i32 %2436, 1
  br label %Handler_0x1a30.exit.i88

2525:                                             ; preds = %2520
  %2526 = add nsw i32 %2521, -1
  %2527 = zext nneg i32 %2526 to i64
  %2528 = lshr i64 %2492, %2527
  %2529 = lshr i64 %2528, 1
  %2530 = trunc nuw nsw i64 %2529 to i32
  br label %Handler_0x1a30.exit.i88

2531:                                             ; preds = %__block_stub_0.17.exit
  unreachable

Handler_0x1a30.exit.i88:                          ; preds = %2525, %2523, %2520, %2517, %2509, %2506, %2504, %2502, %2500, %2498, %2496
  %2532 = phi i32 [ %2524, %2523 ], [ %2497, %2496 ], [ %2499, %2498 ], [ %2501, %2500 ], [ %2503, %2502 ], [ %2505, %2504 ], [ %2508, %2506 ], [ %2436, %2509 ], [ %2519, %2517 ], [ %2436, %2520 ], [ %2530, %2525 ]
  store i32 %2532, ptr %14, align 1, !alias.scope !3639
  store i32 %60, ptr %58, align 1, !alias.scope !3642
  %2533 = load i32, ptr %61, align 1, !alias.scope !3645
  %2534 = load i32, ptr %63, align 1, !alias.scope !3648
  %2535 = icmp ugt i32 %2533, %2534
  br i1 %2535, label %inst_0x1dba.i.i90, label %__block_stub_0.15.exit

inst_0x1dba.i.i90:                                ; preds = %Handler_0x1a30.exit.i88
  tail call void @exit(i32 1) #15, !noalias !3651
  unreachable

__block_stub_0.15.exit:                           ; preds = %Handler_0x1a30.exit.i88
  %2536 = load i64, ptr %66, align 1, !alias.scope !3654
  %2537 = load i32, ptr %68, align 1, !alias.scope !3657
  %2538 = trunc i32 %2537 to i16
  %2539 = getelementptr inbounds nuw i8, ptr %4, i64 %2536
  store i16 %2538, ptr %2539, align 1, !alias.scope !3660
  store i16 %2341, ptr %420, align 1, !alias.scope !3663
  %2540 = load i16, ptr %2488, align 1, !alias.scope !3666
  %2541 = zext i16 %2540 to i32
  store i32 %2541, ptr %10, align 1, !alias.scope !3669
  %2542 = zext i32 %2532 to i64
  switch i64 %2495, label %2575 [
    i64 0, label %2640
    i64 1, label %2656
    i64 2, label %2672
    i64 3, label %2687
    i64 4, label %2702
    i64 5, label %2717
    i64 6, label %2543
    i64 7, label %2559
  ]

2543:                                             ; preds = %__block_stub_0.15.exit
  %2544 = and i32 %2491, 15
  %2545 = trunc nuw nsw i32 %2544 to i8
  switch i8 %2545, label %2576 [
    i8 0, label %.thread192
    i8 1, label %.thread194
  ]

.thread194:                                       ; preds = %2543
  %2546 = shl i32 %2532, 1
  %2547 = load i64, ptr %66, align 1, !alias.scope !3672
  %2548 = load i32, ptr %68, align 1, !alias.scope !3675
  %2549 = trunc i32 %2548 to i16
  %2550 = getelementptr inbounds nuw i8, ptr %4, i64 %2547
  store i16 %2549, ptr %2550, align 1, !alias.scope !3678
  store i32 %75, ptr %73, align 1, !alias.scope !3681
  store i16 7, ptr %0, align 2, !alias.scope !2583
  store i16 7, ptr %1, align 2, !alias.scope !2583
  %2551 = load i16, ptr %2488, align 1, !alias.scope !3684
  %2552 = zext i16 %2551 to i32
  store i32 %2552, ptr %10, align 1, !alias.scope !3687
  br label %2589

.thread192:                                       ; preds = %2543
  %2553 = load i64, ptr %66, align 1, !alias.scope !3672
  %2554 = load i32, ptr %68, align 1, !alias.scope !3675
  %2555 = trunc i32 %2554 to i16
  %2556 = getelementptr inbounds nuw i8, ptr %4, i64 %2553
  store i16 %2555, ptr %2556, align 1, !alias.scope !3678
  store i32 %75, ptr %73, align 1, !alias.scope !3681
  store i16 7, ptr %0, align 2, !alias.scope !2583
  store i16 7, ptr %1, align 2, !alias.scope !2583
  %2557 = load i16, ptr %2488, align 1, !alias.scope !3684
  %2558 = zext i16 %2557 to i32
  store i32 %2558, ptr %10, align 1, !alias.scope !3687
  br label %2606

2559:                                             ; preds = %__block_stub_0.15.exit
  %2560 = and i32 %2491, 15
  %2561 = trunc nuw nsw i32 %2560 to i8
  switch i8 %2561, label %2592 [
    i8 0, label %.thread195
    i8 1, label %.thread197
  ]

.thread195:                                       ; preds = %2559
  %2562 = load i64, ptr %66, align 1, !alias.scope !3672
  %2563 = load i32, ptr %68, align 1, !alias.scope !3675
  %2564 = trunc i32 %2563 to i16
  %2565 = getelementptr inbounds nuw i8, ptr %4, i64 %2562
  store i16 %2564, ptr %2565, align 1, !alias.scope !3678
  store i32 %75, ptr %73, align 1, !alias.scope !3681
  store i16 7, ptr %0, align 2, !alias.scope !2583
  store i16 7, ptr %1, align 2, !alias.scope !2583
  %2566 = load i16, ptr %2488, align 1, !alias.scope !3684
  %2567 = zext i16 %2566 to i32
  store i32 %2567, ptr %10, align 1, !alias.scope !3687
  br label %2623

.thread197:                                       ; preds = %2559
  %2568 = lshr i32 %2532, 2
  %2569 = load i64, ptr %66, align 1, !alias.scope !3672
  %2570 = load i32, ptr %68, align 1, !alias.scope !3675
  %2571 = trunc i32 %2570 to i16
  %2572 = getelementptr inbounds nuw i8, ptr %4, i64 %2569
  store i16 %2571, ptr %2572, align 1, !alias.scope !3678
  store i32 %75, ptr %73, align 1, !alias.scope !3681
  store i16 7, ptr %0, align 2, !alias.scope !2583
  store i16 7, ptr %1, align 2, !alias.scope !2583
  %2573 = load i16, ptr %2488, align 1, !alias.scope !3684
  %2574 = zext i16 %2573 to i32
  store i32 %2574, ptr %10, align 1, !alias.scope !3687
  br label %2623

2575:                                             ; preds = %__block_stub_0.15.exit
  unreachable

2576:                                             ; preds = %2543
  %2577 = add nsw i32 %2544, -1
  %2578 = zext nneg i32 %2577 to i64
  %2579 = shl nuw nsw i64 %2542, %2578
  %2580 = shl nuw i64 %2579, 1
  %2581 = load i64, ptr %66, align 1, !alias.scope !3672
  %2582 = load i32, ptr %68, align 1, !alias.scope !3675
  %2583 = trunc i32 %2582 to i16
  %2584 = getelementptr inbounds nuw i8, ptr %4, i64 %2581
  store i16 %2583, ptr %2584, align 1, !alias.scope !3678
  store i32 %75, ptr %73, align 1, !alias.scope !3681
  store i16 7, ptr %0, align 2, !alias.scope !2583
  store i16 7, ptr %1, align 2, !alias.scope !2583
  %2585 = load i16, ptr %2488, align 1, !alias.scope !3684
  %2586 = zext i16 %2585 to i32
  store i32 %2586, ptr %10, align 1, !alias.scope !3687
  %2587 = shl i64 %2580, %2578
  %2588 = trunc i64 %2587 to i32
  br label %2589

2589:                                             ; preds = %.thread194, %2576
  %2590 = phi i32 [ %2588, %2576 ], [ %2546, %.thread194 ]
  %2591 = shl i32 %2590, 1
  br label %2606

2592:                                             ; preds = %2559
  %2593 = add nsw i32 %2560, -1
  %2594 = zext nneg i32 %2593 to i64
  %2595 = lshr i64 %2542, %2594
  %2596 = lshr i64 %2595, 1
  %2597 = load i64, ptr %66, align 1, !alias.scope !3672
  %2598 = load i32, ptr %68, align 1, !alias.scope !3675
  %2599 = trunc i32 %2598 to i16
  %2600 = getelementptr inbounds nuw i8, ptr %4, i64 %2597
  store i16 %2599, ptr %2600, align 1, !alias.scope !3678
  store i32 %75, ptr %73, align 1, !alias.scope !3681
  store i16 7, ptr %0, align 2, !alias.scope !2583
  store i16 7, ptr %1, align 2, !alias.scope !2583
  %2601 = load i16, ptr %2488, align 1, !alias.scope !3684
  %2602 = zext i16 %2601 to i32
  store i32 %2602, ptr %10, align 1, !alias.scope !3687
  %2603 = lshr i64 %2596, %2594
  %2604 = lshr i64 %2603, 1
  %2605 = trunc nuw nsw i64 %2604 to i32
  br label %2623

2606:                                             ; preds = %.thread192, %2589
  %2607 = phi i32 [ %2532, %.thread192 ], [ %2591, %2589 ]
  store i32 %2607, ptr %14, align 1, !alias.scope !3690
  store i32 %60, ptr %58, align 1, !alias.scope !3693
  %2608 = load i64, ptr %66, align 1, !alias.scope !3696
  %2609 = load i32, ptr %68, align 1, !alias.scope !3699
  %2610 = trunc i32 %2609 to i16
  %2611 = getelementptr inbounds nuw i8, ptr %4, i64 %2608
  store i16 %2610, ptr %2611, align 1, !alias.scope !3702
  store i32 0, ptr %72, align 1, !alias.scope !3705
  store i32 %2189, ptr %127, align 1, !alias.scope !3708
  store i32 1, ptr %128, align 1, !alias.scope !3711
  store i32 %1011, ptr %129, align 1, !alias.scope !3714
  %2612 = and i32 %2348, 15
  %2613 = trunc nuw nsw i32 %2612 to i8
  switch i8 %2613, label %2614 [
    i8 0, label %2734
    i8 1, label %2620
  ]

2614:                                             ; preds = %2606
  %2615 = zext i32 %2483 to i64
  %2616 = add nsw i32 %2612, -1
  %2617 = zext nneg i32 %2616 to i64
  %2618 = shl nuw nsw i64 %2615, %2617
  %2619 = trunc i64 %2618 to i32
  br label %2620

2620:                                             ; preds = %2614, %2606
  %2621 = phi i32 [ %2619, %2614 ], [ %2483, %2606 ]
  %2622 = shl i32 %2621, 1
  br label %2734

2623:                                             ; preds = %.thread195, %.thread197, %2592
  %2624 = phi i32 [ %2605, %2592 ], [ %2532, %.thread195 ], [ %2568, %.thread197 ]
  store i32 %2624, ptr %14, align 1, !alias.scope !3690
  store i32 %60, ptr %58, align 1, !alias.scope !3693
  %2625 = load i64, ptr %66, align 1, !alias.scope !3696
  %2626 = load i32, ptr %68, align 1, !alias.scope !3699
  %2627 = trunc i32 %2626 to i16
  %2628 = getelementptr inbounds nuw i8, ptr %4, i64 %2625
  store i16 %2627, ptr %2628, align 1, !alias.scope !3702
  store i32 0, ptr %72, align 1, !alias.scope !3705
  store i32 %2189, ptr %127, align 1, !alias.scope !3708
  store i32 1, ptr %128, align 1, !alias.scope !3711
  store i32 %1011, ptr %129, align 1, !alias.scope !3714
  %2629 = and i32 %2348, 15
  %2630 = trunc nuw nsw i32 %2629 to i8
  switch i8 %2630, label %2633 [
    i8 0, label %2747
    i8 1, label %2631
  ]

2631:                                             ; preds = %2623
  %2632 = lshr i32 %2483, 1
  br label %2747

2633:                                             ; preds = %2623
  %2634 = zext i32 %2483 to i64
  %2635 = add nsw i32 %2629, -1
  %2636 = zext nneg i32 %2635 to i64
  %2637 = lshr i64 %2634, %2636
  %2638 = lshr i64 %2637, 1
  %2639 = trunc nuw nsw i64 %2638 to i32
  br label %2747

2640:                                             ; preds = %__block_stub_0.15.exit
  %2641 = load i64, ptr %66, align 1, !alias.scope !3672
  %2642 = load i32, ptr %68, align 1, !alias.scope !3675
  %2643 = trunc i32 %2642 to i16
  %2644 = getelementptr inbounds nuw i8, ptr %4, i64 %2641
  store i16 %2643, ptr %2644, align 1, !alias.scope !3678
  %2645 = load i16, ptr %2488, align 1, !alias.scope !3684
  %2646 = zext i16 %2645 to i32
  store i32 %2646, ptr %10, align 1, !alias.scope !3687
  %2647 = load i64, ptr %66, align 1, !alias.scope !3696
  %2648 = load i32, ptr %68, align 1, !alias.scope !3699
  %2649 = trunc i32 %2648 to i16
  %2650 = getelementptr inbounds nuw i8, ptr %4, i64 %2647
  store i16 %2649, ptr %2650, align 1, !alias.scope !3702
  %2651 = add i32 %2483, %2348
  store i16 %2341, ptr %387, align 1, !alias.scope !3717
  %2652 = load i16, ptr %2488, align 1, !alias.scope !3720
  %2653 = zext i16 %2652 to i32
  store i32 %2653, ptr %10, align 1, !alias.scope !3723
  store i32 4, ptr %11, align 1, !alias.scope !3726
  %2654 = mul i32 %2491, 3
  %2655 = add i32 %2532, %2654
  br label %Handler_0x1d90.exit.i99

2656:                                             ; preds = %__block_stub_0.15.exit
  %2657 = load i64, ptr %66, align 1, !alias.scope !3672
  %2658 = load i32, ptr %68, align 1, !alias.scope !3675
  %2659 = trunc i32 %2658 to i16
  %2660 = getelementptr inbounds nuw i8, ptr %4, i64 %2657
  store i16 %2659, ptr %2660, align 1, !alias.scope !3678
  store i32 %75, ptr %73, align 1, !alias.scope !3681
  store i16 7, ptr %0, align 2, !alias.scope !2583
  store i16 7, ptr %1, align 2, !alias.scope !2583
  %2661 = load i16, ptr %2488, align 1, !alias.scope !3684
  %2662 = zext i16 %2661 to i32
  store i32 %2662, ptr %10, align 1, !alias.scope !3687
  %2663 = load i64, ptr %66, align 1, !alias.scope !3696
  %2664 = load i32, ptr %68, align 1, !alias.scope !3699
  %2665 = trunc i32 %2664 to i16
  %2666 = getelementptr inbounds nuw i8, ptr %4, i64 %2663
  store i16 %2665, ptr %2666, align 1, !alias.scope !3702
  %2667 = sub i32 %2483, %2348
  store i32 %2667, ptr %134, align 1, !alias.scope !3729
  store i8 %2486, ptr %333, align 1, !alias.scope !3732
  store i16 %2341, ptr %387, align 1, !alias.scope !3717
  %2668 = load i16, ptr %2488, align 1, !alias.scope !3720
  %2669 = zext i16 %2668 to i32
  store i32 %2669, ptr %10, align 1, !alias.scope !3723
  store i32 4, ptr %11, align 1, !alias.scope !3726
  %2670 = mul i32 %2491, -3
  %2671 = add i32 %2532, %2670
  br label %Handler_0x1d90.exit.i99

2672:                                             ; preds = %__block_stub_0.15.exit
  %2673 = and i32 %2532, %2491
  %2674 = load i64, ptr %66, align 1, !alias.scope !3672
  %2675 = load i32, ptr %68, align 1, !alias.scope !3675
  %2676 = trunc i32 %2675 to i16
  %2677 = getelementptr inbounds nuw i8, ptr %4, i64 %2674
  store i16 %2676, ptr %2677, align 1, !alias.scope !3678
  store i32 %75, ptr %73, align 1, !alias.scope !3681
  store i16 7, ptr %0, align 2, !alias.scope !2583
  store i16 7, ptr %1, align 2, !alias.scope !2583
  %2678 = load i16, ptr %2488, align 1, !alias.scope !3684
  %2679 = zext i16 %2678 to i32
  store i32 %2679, ptr %10, align 1, !alias.scope !3687
  store i32 %2673, ptr %14, align 1, !alias.scope !3690
  store i32 %60, ptr %58, align 1, !alias.scope !3693
  %2680 = load i64, ptr %66, align 1, !alias.scope !3696
  %2681 = load i32, ptr %68, align 1, !alias.scope !3699
  %2682 = trunc i32 %2681 to i16
  %2683 = getelementptr inbounds nuw i8, ptr %4, i64 %2680
  store i16 %2682, ptr %2683, align 1, !alias.scope !3702
  store i32 0, ptr %72, align 1, !alias.scope !3705
  %2684 = and i32 %2483, %2348
  store i32 %2684, ptr %134, align 1, !alias.scope !3729
  store i8 %2486, ptr %333, align 1, !alias.scope !3732
  store i8 %2393, ptr %338, align 1, !alias.scope !3735
  store i16 %2341, ptr %387, align 1, !alias.scope !3717
  %2685 = load i16, ptr %2488, align 1, !alias.scope !3720
  %2686 = zext i16 %2685 to i32
  store i32 %2686, ptr %10, align 1, !alias.scope !3723
  store i32 4, ptr %11, align 1, !alias.scope !3726
  br label %Handler_0x1d90.exit.i99

2687:                                             ; preds = %__block_stub_0.15.exit
  %2688 = or i32 %2532, %2491
  %2689 = load i64, ptr %66, align 1, !alias.scope !3672
  %2690 = load i32, ptr %68, align 1, !alias.scope !3675
  %2691 = trunc i32 %2690 to i16
  %2692 = getelementptr inbounds nuw i8, ptr %4, i64 %2689
  store i16 %2691, ptr %2692, align 1, !alias.scope !3678
  store i32 %75, ptr %73, align 1, !alias.scope !3681
  store i16 7, ptr %0, align 2, !alias.scope !2583
  store i16 7, ptr %1, align 2, !alias.scope !2583
  %2693 = load i16, ptr %2488, align 1, !alias.scope !3684
  %2694 = zext i16 %2693 to i32
  store i32 %2694, ptr %10, align 1, !alias.scope !3687
  store i32 %2688, ptr %14, align 1, !alias.scope !3690
  store i32 %60, ptr %58, align 1, !alias.scope !3693
  %2695 = load i64, ptr %66, align 1, !alias.scope !3696
  %2696 = load i32, ptr %68, align 1, !alias.scope !3699
  %2697 = trunc i32 %2696 to i16
  %2698 = getelementptr inbounds nuw i8, ptr %4, i64 %2695
  store i16 %2697, ptr %2698, align 1, !alias.scope !3702
  store i32 0, ptr %72, align 1, !alias.scope !3705
  store i32 %2189, ptr %127, align 1, !alias.scope !3708
  %2699 = or i32 %2483, %2348
  store i32 %2699, ptr %134, align 1, !alias.scope !3729
  store i8 %2486, ptr %333, align 1, !alias.scope !3732
  store i8 %2393, ptr %338, align 1, !alias.scope !3735
  store i16 %2341, ptr %387, align 1, !alias.scope !3717
  %2700 = load i16, ptr %2488, align 1, !alias.scope !3720
  %2701 = zext i16 %2700 to i32
  store i32 %2701, ptr %10, align 1, !alias.scope !3723
  store i32 4, ptr %11, align 1, !alias.scope !3726
  br label %Handler_0x1d90.exit.i99

2702:                                             ; preds = %__block_stub_0.15.exit
  %2703 = xor i32 %2532, %2491
  %2704 = load i64, ptr %66, align 1, !alias.scope !3672
  %2705 = load i32, ptr %68, align 1, !alias.scope !3675
  %2706 = trunc i32 %2705 to i16
  %2707 = getelementptr inbounds nuw i8, ptr %4, i64 %2704
  store i16 %2706, ptr %2707, align 1, !alias.scope !3678
  store i32 %75, ptr %73, align 1, !alias.scope !3681
  store i16 7, ptr %0, align 2, !alias.scope !2583
  store i16 7, ptr %1, align 2, !alias.scope !2583
  %2708 = load i16, ptr %2488, align 1, !alias.scope !3684
  %2709 = zext i16 %2708 to i32
  store i32 %2709, ptr %10, align 1, !alias.scope !3687
  store i32 %2532, ptr %14, align 1, !alias.scope !3690
  store i32 %60, ptr %58, align 1, !alias.scope !3693
  %2710 = load i64, ptr %66, align 1, !alias.scope !3696
  %2711 = load i32, ptr %68, align 1, !alias.scope !3699
  %2712 = trunc i32 %2711 to i16
  %2713 = getelementptr inbounds nuw i8, ptr %4, i64 %2710
  store i16 %2712, ptr %2713, align 1, !alias.scope !3702
  store i32 0, ptr %72, align 1, !alias.scope !3705
  store i32 %2189, ptr %127, align 1, !alias.scope !3708
  store i32 1, ptr %128, align 1, !alias.scope !3711
  %2714 = xor i32 %2483, %2348
  store i32 %2714, ptr %134, align 1, !alias.scope !3729
  store i8 %2486, ptr %333, align 1, !alias.scope !3732
  store i8 %2393, ptr %338, align 1, !alias.scope !3735
  store i16 %2341, ptr %387, align 1, !alias.scope !3717
  %2715 = load i16, ptr %2488, align 1, !alias.scope !3720
  %2716 = zext i16 %2715 to i32
  store i32 %2716, ptr %10, align 1, !alias.scope !3723
  store i32 4, ptr %11, align 1, !alias.scope !3726
  br label %Handler_0x1d90.exit.i99

2717:                                             ; preds = %__block_stub_0.15.exit
  %2718 = and i32 %2532, 65535
  %2719 = xor i32 %2718, 65535
  %2720 = load i64, ptr %66, align 1, !alias.scope !3672
  %2721 = load i32, ptr %68, align 1, !alias.scope !3675
  %2722 = trunc i32 %2721 to i16
  %2723 = getelementptr inbounds nuw i8, ptr %4, i64 %2720
  store i16 %2722, ptr %2723, align 1, !alias.scope !3678
  store i32 %75, ptr %73, align 1, !alias.scope !3681
  store i16 7, ptr %0, align 2, !alias.scope !2583
  store i16 7, ptr %1, align 2, !alias.scope !2583
  %2724 = load i16, ptr %2488, align 1, !alias.scope !3684
  %2725 = zext i16 %2724 to i32
  store i32 %2725, ptr %10, align 1, !alias.scope !3687
  store i32 %2718, ptr %14, align 1, !alias.scope !3690
  store i32 %60, ptr %58, align 1, !alias.scope !3693
  %2726 = load i64, ptr %66, align 1, !alias.scope !3696
  %2727 = load i32, ptr %68, align 1, !alias.scope !3699
  %2728 = trunc i32 %2727 to i16
  %2729 = getelementptr inbounds nuw i8, ptr %4, i64 %2726
  store i16 %2728, ptr %2729, align 1, !alias.scope !3702
  store i32 0, ptr %72, align 1, !alias.scope !3705
  store i32 %2189, ptr %127, align 1, !alias.scope !3708
  store i32 1, ptr %128, align 1, !alias.scope !3711
  %2730 = and i32 %2483, 65535
  %2731 = xor i32 %2730, 65535
  store i32 %2731, ptr %134, align 1, !alias.scope !3729
  store i8 %2486, ptr %333, align 1, !alias.scope !3732
  store i8 %2393, ptr %338, align 1, !alias.scope !3735
  store i16 %2341, ptr %387, align 1, !alias.scope !3717
  %2732 = load i16, ptr %2488, align 1, !alias.scope !3720
  %2733 = zext i16 %2732 to i32
  store i32 %2733, ptr %10, align 1, !alias.scope !3723
  store i32 4, ptr %11, align 1, !alias.scope !3726
  br label %Handler_0x1d90.exit.i99

2734:                                             ; preds = %2606, %2620
  %2735 = phi i32 [ %2483, %2606 ], [ %2622, %2620 ]
  store i32 %2735, ptr %134, align 1, !alias.scope !3729
  store i8 %2486, ptr %333, align 1, !alias.scope !3732
  store i8 %2393, ptr %338, align 1, !alias.scope !3735
  store i16 %2341, ptr %387, align 1, !alias.scope !3717
  %2736 = load i16, ptr %2488, align 1, !alias.scope !3720
  %2737 = zext i16 %2736 to i32
  store i32 %2737, ptr %10, align 1, !alias.scope !3723
  store i32 4, ptr %11, align 1, !alias.scope !3726
  switch i8 %2545, label %2738 [
    i8 0, label %Handler_0x1d90.exit.i99
    i8 1, label %2744
  ]

2738:                                             ; preds = %2734
  %2739 = zext i32 %2607 to i64
  %2740 = add nsw i32 %2544, -1
  %2741 = zext nneg i32 %2740 to i64
  %2742 = shl nuw nsw i64 %2739, %2741
  %2743 = trunc i64 %2742 to i32
  br label %2744

2744:                                             ; preds = %2738, %2734
  %2745 = phi i32 [ %2743, %2738 ], [ %2607, %2734 ]
  %2746 = shl i32 %2745, 1
  br label %Handler_0x1d90.exit.i99

2747:                                             ; preds = %2623, %2631, %2633
  %2748 = phi i32 [ %2639, %2633 ], [ %2483, %2623 ], [ %2632, %2631 ]
  store i32 %2748, ptr %134, align 1, !alias.scope !3729
  store i8 %2486, ptr %333, align 1, !alias.scope !3732
  store i8 %2393, ptr %338, align 1, !alias.scope !3735
  store i16 %2341, ptr %387, align 1, !alias.scope !3717
  %2749 = load i16, ptr %2488, align 1, !alias.scope !3720
  %2750 = zext i16 %2749 to i32
  store i32 %2750, ptr %10, align 1, !alias.scope !3723
  store i32 4, ptr %11, align 1, !alias.scope !3726
  switch i8 %2561, label %2753 [
    i8 0, label %Handler_0x1d90.exit.i99
    i8 1, label %2751
  ]

2751:                                             ; preds = %2747
  %2752 = lshr i32 %2624, 1
  br label %Handler_0x1d90.exit.i99

2753:                                             ; preds = %2747
  %2754 = zext i32 %2624 to i64
  %2755 = add nsw i32 %2560, -1
  %2756 = zext nneg i32 %2755 to i64
  %2757 = lshr i64 %2754, %2756
  %2758 = lshr i64 %2757, 1
  %2759 = trunc nuw nsw i64 %2758 to i32
  br label %Handler_0x1d90.exit.i99

Handler_0x1d90.exit.i99:                          ; preds = %2640, %2656, %2672, %2687, %2702, %2717, %2734, %2744, %2747, %2751, %2753
  %2760 = phi i32 [ %2748, %2751 ], [ %2651, %2640 ], [ %2667, %2656 ], [ %2684, %2672 ], [ %2699, %2687 ], [ %2714, %2702 ], [ %2731, %2717 ], [ %2735, %2734 ], [ %2735, %2744 ], [ %2748, %2747 ], [ %2748, %2753 ]
  %2761 = phi i32 [ %2752, %2751 ], [ %2655, %2640 ], [ %2671, %2656 ], [ %2673, %2672 ], [ %2688, %2687 ], [ %2703, %2702 ], [ %2719, %2717 ], [ %2607, %2734 ], [ %2746, %2744 ], [ %2624, %2747 ], [ %2759, %2753 ]
  store i32 %2761, ptr %14, align 1, !alias.scope !3738
  store i32 %60, ptr %58, align 1, !alias.scope !3741
  %2762 = load i64, ptr %66, align 1, !alias.scope !3744
  %2763 = load i32, ptr %68, align 1, !alias.scope !3747
  %2764 = trunc i32 %2763 to i16
  %2765 = getelementptr inbounds nuw i8, ptr %4, i64 %2762
  store i16 %2764, ptr %2765, align 1, !alias.scope !3750
  store i32 0, ptr %72, align 1, !alias.scope !3753
  store i32 %2189, ptr %127, align 1, !alias.scope !3756
  store i32 217, ptr %128, align 1, !alias.scope !3759
  store i32 %1011, ptr %129, align 1, !alias.scope !3762
  %2766 = zext i32 %2760 to i64
  %2767 = load i64, ptr %392, align 1, !alias.scope !3765
  %2768 = add i64 %2767, -6368
  %2769 = tail call i64 @llvm.fshl.i64(i64 %2768, i64 %2768, i64 60)
  switch i64 %2769, label %2805 [
    i64 0, label %2770
    i64 1, label %2772
    i64 2, label %2774
    i64 3, label %2776
    i64 4, label %2778
    i64 5, label %2780
    i64 6, label %2783
    i64 7, label %2794
  ]

2770:                                             ; preds = %Handler_0x1d90.exit.i99
  %2771 = add i32 %2760, %2348
  br label %__block_stub_0.9.exit

2772:                                             ; preds = %Handler_0x1d90.exit.i99
  %2773 = sub i32 %2760, %2348
  br label %__block_stub_0.9.exit

2774:                                             ; preds = %Handler_0x1d90.exit.i99
  %2775 = and i32 %2760, %2348
  br label %__block_stub_0.9.exit

2776:                                             ; preds = %Handler_0x1d90.exit.i99
  %2777 = or i32 %2760, %2348
  br label %__block_stub_0.9.exit

2778:                                             ; preds = %Handler_0x1d90.exit.i99
  %2779 = xor i32 %2760, %2348
  br label %__block_stub_0.9.exit

2780:                                             ; preds = %Handler_0x1d90.exit.i99
  %2781 = and i32 %2760, 65535
  %2782 = xor i32 %2781, 65535
  br label %__block_stub_0.9.exit

2783:                                             ; preds = %Handler_0x1d90.exit.i99
  %2784 = and i32 %2348, 15
  %2785 = trunc nuw nsw i32 %2784 to i8
  switch i8 %2785, label %2786 [
    i8 0, label %__block_stub_0.9.exit
    i8 1, label %2791
  ]

2786:                                             ; preds = %2783
  %2787 = add nsw i32 %2784, -1
  %2788 = zext nneg i32 %2787 to i64
  %2789 = shl nuw nsw i64 %2766, %2788
  %2790 = trunc i64 %2789 to i32
  br label %2791

2791:                                             ; preds = %2786, %2783
  %2792 = phi i32 [ %2790, %2786 ], [ %2760, %2783 ]
  %2793 = shl i32 %2792, 1
  br label %__block_stub_0.9.exit

2794:                                             ; preds = %Handler_0x1d90.exit.i99
  %2795 = and i32 %2348, 15
  %2796 = trunc nuw nsw i32 %2795 to i8
  switch i8 %2796, label %2799 [
    i8 0, label %__block_stub_0.9.exit
    i8 1, label %2797
  ]

2797:                                             ; preds = %2794
  %2798 = lshr i32 %2760, 1
  br label %__block_stub_0.9.exit

2799:                                             ; preds = %2794
  %2800 = add nsw i32 %2795, -1
  %2801 = zext nneg i32 %2800 to i64
  %2802 = lshr i64 %2766, %2801
  %2803 = lshr i64 %2802, 1
  %2804 = trunc nuw nsw i64 %2803 to i32
  br label %__block_stub_0.9.exit

2805:                                             ; preds = %Handler_0x1d90.exit.i99
  unreachable

__block_stub_0.9.exit:                            ; preds = %2770, %2772, %2774, %2776, %2778, %2780, %2783, %2791, %2794, %2797, %2799
  %2806 = phi i32 [ %2798, %2797 ], [ %2771, %2770 ], [ %2773, %2772 ], [ %2775, %2774 ], [ %2777, %2776 ], [ %2779, %2778 ], [ %2782, %2780 ], [ %2760, %2783 ], [ %2793, %2791 ], [ %2760, %2794 ], [ %2804, %2799 ]
  store i32 %2806, ptr %134, align 1, !alias.scope !3768
  store i8 %2486, ptr %333, align 1, !alias.scope !3771
  store i8 %2393, ptr %338, align 1, !alias.scope !3774
  store i8 %2396, ptr %408, align 1, !alias.scope !3777
  store i32 %75, ptr %73, align 1, !alias.scope !3780
  store i16 7, ptr %0, align 2, !alias.scope !2583
  store i16 7, ptr %1, align 2, !alias.scope !2583
  store i16 226, ptr %2, align 2, !alias.scope !2583
  store i16 3, ptr %3, align 2, !alias.scope !2583
  store i16 39, ptr %4, align 2, !alias.scope !2583
  %2807 = load i16, ptr %2488, align 1, !alias.scope !3783
  %2808 = zext i16 %2807 to i32
  store i32 %2808, ptr %10, align 1, !alias.scope !3786
  %2809 = zext i32 %2761 to i64
  switch i64 %2495, label %2845 [
    i64 0, label %2810
    i64 1, label %2812
    i64 2, label %2814
    i64 3, label %2816
    i64 4, label %2818
    i64 5, label %2820
    i64 6, label %2823
    i64 7, label %2834
  ]

2810:                                             ; preds = %__block_stub_0.9.exit
  %2811 = add i32 %2761, %2491
  br label %Handler_0x1d90.exit.i103

2812:                                             ; preds = %__block_stub_0.9.exit
  %2813 = sub i32 %2761, %2491
  br label %Handler_0x1d90.exit.i103

2814:                                             ; preds = %__block_stub_0.9.exit
  %2815 = and i32 %2761, %2491
  br label %Handler_0x1d90.exit.i103

2816:                                             ; preds = %__block_stub_0.9.exit
  %2817 = or i32 %2761, %2491
  br label %Handler_0x1d90.exit.i103

2818:                                             ; preds = %__block_stub_0.9.exit
  %2819 = xor i32 %2761, %2491
  br label %Handler_0x1d90.exit.i103

2820:                                             ; preds = %__block_stub_0.9.exit
  %2821 = and i32 %2761, 65535
  %2822 = xor i32 %2821, 65535
  br label %Handler_0x1d90.exit.i103

2823:                                             ; preds = %__block_stub_0.9.exit
  %2824 = and i32 %2491, 15
  %2825 = trunc nuw nsw i32 %2824 to i8
  switch i8 %2825, label %2826 [
    i8 0, label %Handler_0x1d90.exit.i103
    i8 1, label %2831
  ]

2826:                                             ; preds = %2823
  %2827 = add nsw i32 %2824, -1
  %2828 = zext nneg i32 %2827 to i64
  %2829 = shl nuw nsw i64 %2809, %2828
  %2830 = trunc i64 %2829 to i32
  br label %2831

2831:                                             ; preds = %2826, %2823
  %2832 = phi i32 [ %2830, %2826 ], [ %2761, %2823 ]
  %2833 = shl i32 %2832, 1
  br label %Handler_0x1d90.exit.i103

2834:                                             ; preds = %__block_stub_0.9.exit
  %2835 = and i32 %2491, 15
  %2836 = trunc nuw nsw i32 %2835 to i8
  switch i8 %2836, label %2839 [
    i8 0, label %Handler_0x1d90.exit.i103
    i8 1, label %2837
  ]

2837:                                             ; preds = %2834
  %2838 = lshr i32 %2761, 1
  br label %Handler_0x1d90.exit.i103

2839:                                             ; preds = %2834
  %2840 = add nsw i32 %2835, -1
  %2841 = zext nneg i32 %2840 to i64
  %2842 = lshr i64 %2809, %2841
  %2843 = lshr i64 %2842, 1
  %2844 = trunc nuw nsw i64 %2843 to i32
  br label %Handler_0x1d90.exit.i103

2845:                                             ; preds = %__block_stub_0.9.exit
  unreachable

Handler_0x1d90.exit.i103:                         ; preds = %2810, %2812, %2814, %2816, %2818, %2820, %2823, %2831, %2834, %2837, %2839
  %2846 = phi i32 [ %2838, %2837 ], [ %2811, %2810 ], [ %2813, %2812 ], [ %2815, %2814 ], [ %2817, %2816 ], [ %2819, %2818 ], [ %2822, %2820 ], [ %2761, %2823 ], [ %2833, %2831 ], [ %2761, %2834 ], [ %2844, %2839 ]
  %2847 = load i64, ptr %66, align 1, !alias.scope !3789
  %2848 = load i32, ptr %68, align 1, !alias.scope !3792
  %2849 = trunc i32 %2848 to i16
  %2850 = getelementptr inbounds nuw i8, ptr %4, i64 %2847
  store i16 %2849, ptr %2850, align 1, !alias.scope !3795
  %2851 = load i64, ptr %421, align 1, !alias.scope !3798
  %2852 = add i64 %2851, -6496
  %2853 = tail call i64 @llvm.fshl.i64(i64 %2852, i64 %2852, i64 60)
  switch i64 %2853, label %2875 [
    i64 0, label %2854
    i64 1, label %2857
    i64 2, label %2861
    i64 3, label %2864
    i64 4, label %2868
    i64 5, label %2871
  ]

2854:                                             ; preds = %Handler_0x1d90.exit.i103
  %2855 = load i8, ptr %424, align 1, !alias.scope !3801
  %2856 = zext i8 %2855 to i32
  br label %Handler_0x1a90.exit.i

2857:                                             ; preds = %Handler_0x1d90.exit.i103
  %2858 = load i8, ptr %424, align 1, !alias.scope !3804
  %2859 = icmp eq i8 %2858, 0
  %2860 = zext i1 %2859 to i32
  br label %Handler_0x1a90.exit.i

2861:                                             ; preds = %Handler_0x1d90.exit.i103
  %2862 = load i8, ptr %423, align 1, !alias.scope !3807
  %2863 = zext i8 %2862 to i32
  br label %Handler_0x1a90.exit.i

2864:                                             ; preds = %Handler_0x1d90.exit.i103
  %2865 = load i8, ptr %423, align 1, !alias.scope !3810
  %2866 = icmp eq i8 %2865, 0
  %2867 = zext i1 %2866 to i32
  br label %Handler_0x1a90.exit.i

2868:                                             ; preds = %Handler_0x1d90.exit.i103
  %2869 = load i8, ptr %422, align 1, !alias.scope !3813
  %2870 = zext i8 %2869 to i32
  br label %Handler_0x1a90.exit.i

2871:                                             ; preds = %Handler_0x1d90.exit.i103
  %2872 = load i8, ptr %422, align 1, !alias.scope !3816
  %2873 = icmp eq i8 %2872, 0
  %2874 = zext i1 %2873 to i32
  br label %Handler_0x1a90.exit.i

2875:                                             ; preds = %Handler_0x1d90.exit.i103
  unreachable

Handler_0x1a90.exit.i:                            ; preds = %2871, %2868, %2864, %2861, %2857, %2854
  %2876 = phi i32 [ %2874, %2871 ], [ %2856, %2854 ], [ %2860, %2857 ], [ %2863, %2861 ], [ %2867, %2864 ], [ %2870, %2868 ]
  store i32 %2876, ptr %425, align 1, !alias.scope !3819
  %2877 = load i32, ptr %426, align 1, !alias.scope !3822
  %2878 = icmp eq i32 %2877, 0
  br i1 %2878, label %inst_0x1de81.i.i, label %Handler_0x1dc0.exit.i

inst_0x1de81.i.i:                                 ; preds = %Handler_0x1a90.exit.i
  %2879 = load i32, ptr %427, align 1, !alias.scope !3825
  %2880 = add i32 %2879, 6
  store i32 %2880, ptr %427, align 1, !alias.scope !3828
  br label %Handler_0x1dc0.exit.i

Handler_0x1dc0.exit.i:                            ; preds = %inst_0x1de81.i.i, %Handler_0x1a90.exit.i
  %2881 = load i16, ptr %2488, align 1, !alias.scope !3831
  %2882 = zext i16 %2881 to i32
  store i32 %2882, ptr %10, align 1, !alias.scope !3834
  store i32 226, ptr %11, align 1, !alias.scope !3837
  %2883 = zext i32 %2846 to i64
  switch i64 %2495, label %2919 [
    i64 0, label %2884
    i64 1, label %2886
    i64 2, label %2888
    i64 3, label %2890
    i64 4, label %2892
    i64 5, label %2894
    i64 6, label %2897
    i64 7, label %2908
  ]

2884:                                             ; preds = %Handler_0x1dc0.exit.i
  %2885 = add i32 %2846, %2491
  br label %Handler_0x1a30.exit1.i104

2886:                                             ; preds = %Handler_0x1dc0.exit.i
  %2887 = sub i32 %2846, %2491
  br label %Handler_0x1a30.exit1.i104

2888:                                             ; preds = %Handler_0x1dc0.exit.i
  %2889 = and i32 %2846, %2491
  br label %Handler_0x1a30.exit1.i104

2890:                                             ; preds = %Handler_0x1dc0.exit.i
  %2891 = or i32 %2846, %2491
  br label %Handler_0x1a30.exit1.i104

2892:                                             ; preds = %Handler_0x1dc0.exit.i
  %2893 = xor i32 %2846, %2491
  br label %Handler_0x1a30.exit1.i104

2894:                                             ; preds = %Handler_0x1dc0.exit.i
  %2895 = and i32 %2846, 65535
  %2896 = xor i32 %2895, 65535
  br label %Handler_0x1a30.exit1.i104

2897:                                             ; preds = %Handler_0x1dc0.exit.i
  %2898 = and i32 %2491, 15
  %2899 = trunc nuw nsw i32 %2898 to i8
  switch i8 %2899, label %2900 [
    i8 0, label %Handler_0x1a30.exit1.i104
    i8 1, label %2905
  ]

2900:                                             ; preds = %2897
  %2901 = add nsw i32 %2898, -1
  %2902 = zext nneg i32 %2901 to i64
  %2903 = shl nuw nsw i64 %2883, %2902
  %2904 = trunc i64 %2903 to i32
  br label %2905

2905:                                             ; preds = %2900, %2897
  %2906 = phi i32 [ %2904, %2900 ], [ %2846, %2897 ]
  %2907 = shl i32 %2906, 1
  br label %Handler_0x1a30.exit1.i104

2908:                                             ; preds = %Handler_0x1dc0.exit.i
  %2909 = and i32 %2491, 15
  %2910 = trunc nuw nsw i32 %2909 to i8
  switch i8 %2910, label %2913 [
    i8 0, label %Handler_0x1a30.exit1.i104
    i8 1, label %2911
  ]

2911:                                             ; preds = %2908
  %2912 = lshr i32 %2846, 1
  br label %Handler_0x1a30.exit1.i104

2913:                                             ; preds = %2908
  %2914 = add nsw i32 %2909, -1
  %2915 = zext nneg i32 %2914 to i64
  %2916 = lshr i64 %2883, %2915
  %2917 = lshr i64 %2916, 1
  %2918 = trunc nuw nsw i64 %2917 to i32
  br label %Handler_0x1a30.exit1.i104

2919:                                             ; preds = %Handler_0x1dc0.exit.i
  unreachable

Handler_0x1a30.exit1.i104:                        ; preds = %2913, %2911, %2908, %2905, %2897, %2894, %2892, %2890, %2888, %2886, %2884
  %2920 = phi i32 [ %2912, %2911 ], [ %2885, %2884 ], [ %2887, %2886 ], [ %2889, %2888 ], [ %2891, %2890 ], [ %2893, %2892 ], [ %2896, %2894 ], [ %2846, %2897 ], [ %2907, %2905 ], [ %2846, %2908 ], [ %2918, %2913 ]
  store i32 %2920, ptr %14, align 1, !alias.scope !3840
  store i32 %60, ptr %58, align 1, !alias.scope !3843
  %2921 = icmp ult i32 %2533, %2534
  br i1 %2921, label %__block_stub_0.4.exit, label %inst_0x1dba.i2.i105

inst_0x1dba.i2.i105:                              ; preds = %Handler_0x1a30.exit1.i104
  tail call void @exit(i32 1) #15, !noalias !3846
  unreachable

__block_stub_0.4.exit:                            ; preds = %Handler_0x1a30.exit1.i104
  %2922 = load i64, ptr %66, align 1, !alias.scope !3849
  %2923 = load i32, ptr %68, align 1, !alias.scope !3852
  %2924 = trunc i32 %2923 to i16
  %2925 = getelementptr inbounds nuw i8, ptr %4, i64 %2922
  store i16 %2924, ptr %2925, align 1, !alias.scope !3855
  br label %block_0xc.i
}
