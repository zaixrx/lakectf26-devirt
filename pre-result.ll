; Function Attrs: alwaysinline mustprogress sspstrong uwtable
define dso_local void @__vm_stub.26(ptr noalias noundef %memory) local_unnamed_addr #4 {
entry:
  %0 = getelementptr i8, ptr %memory, i64 99648
  %1 = getelementptr i8, ptr %memory, i64 99652
  %2 = getelementptr i8, ptr %memory, i64 99656
  %3 = getelementptr i8, ptr %memory, i64 99660
  %4 = getelementptr i8, ptr %memory, i64 99664
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 32160
  %6 = load i64, ptr %5, align 1, !alias.scope !2691
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 %6
  %8 = load i16, ptr %7, align 1, !alias.scope !2694
  %9 = zext i16 %8 to i32
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 49820
  store i32 %9, ptr %10, align 1, !alias.scope !2697
  %11 = getelementptr inbounds nuw i8, ptr %4, i64 49816
  store i32 4, ptr %11, align 1, !alias.scope !2700
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 49816
  %13 = load i32, ptr %12, align 1, !alias.scope !2703
  %14 = getelementptr inbounds nuw i8, ptr %4, i64 49820
  %15 = load i32, ptr %14, align 1, !alias.scope !2706
  %16 = zext i32 %15 to i64
  %17 = getelementptr inbounds nuw i8, ptr %4, i64 32096
  %18 = load i64, ptr %17, align 1, !alias.scope !2709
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
  store i32 %57, ptr %14, align 1, !alias.scope !2712
  %58 = getelementptr inbounds nuw i8, ptr %4, i64 49820
  %59 = load i32, ptr %58, align 1, !alias.scope !2715
  %60 = and i32 %59, 255
  store i32 %60, ptr %58, align 1, !alias.scope !2718
  %61 = getelementptr inbounds nuw i8, ptr %4, i64 49820
  %62 = load i32, ptr %61, align 1, !alias.scope !2721
  %63 = getelementptr inbounds nuw i8, ptr %4, i64 32856
  %64 = load i32, ptr %63, align 1, !alias.scope !2724
  %65 = icmp ugt i32 %62, %64
  br i1 %65, label %inst_0x1dba.i.i, label %__block_stub_0.25.exit

inst_0x1dba.i.i:                                  ; preds = %Handler_0x1a30.exit.i
  tail call void @exit(i32 1) #15
  unreachable

__block_stub_0.25.exit:                           ; preds = %Handler_0x1a30.exit.i
  %66 = getelementptr inbounds nuw i8, ptr %4, i64 32160
  %67 = load i64, ptr %66, align 1, !alias.scope !2727
  %68 = getelementptr inbounds nuw i8, ptr %4, i64 49820
  %69 = load i32, ptr %68, align 1, !alias.scope !2730
  %70 = trunc i32 %69 to i16
  %71 = getelementptr inbounds nuw i8, ptr %4, i64 %67
  store i16 %70, ptr %71, align 1, !alias.scope !2733
  %72 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %73 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %74 = load i32, ptr %73, align 1, !alias.scope !2736
  %75 = and i32 %74, 255
  %76 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %77 = load i32, ptr %76, align 1, !alias.scope !2739
  %78 = trunc i32 %77 to i16
  %79 = getelementptr inbounds nuw i8, ptr %4, i64 51932
  store i16 %78, ptr %79, align 1, !alias.scope !2742
  store i16 8, ptr %0, align 2, !alias.scope !2745
  store i16 14, ptr %1, align 2, !alias.scope !2745
  store i16 13, ptr %2, align 2, !alias.scope !2745
  store i16 4, ptr %3, align 2, !alias.scope !2745
  store i16 4, ptr %4, align 2, !alias.scope !2745
  %80 = load i16, ptr %7, align 1, !alias.scope !2748
  %81 = zext i16 %80 to i32
  store i32 %81, ptr %10, align 1, !alias.scope !2751
  store i32 4, ptr %11, align 1, !alias.scope !2754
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
  store i32 %119, ptr %14, align 1, !alias.scope !2757
  store i32 %60, ptr %58, align 1, !alias.scope !2760
  %120 = load i64, ptr %66, align 1, !alias.scope !2763
  %121 = load i32, ptr %68, align 1, !alias.scope !2766
  %122 = trunc i32 %121 to i16
  %123 = getelementptr inbounds nuw i8, ptr %4, i64 %120
  store i16 %122, ptr %123, align 1, !alias.scope !2769
  store i32 0, ptr %72, align 1, !alias.scope !2772
  %124 = getelementptr inbounds nuw i8, ptr %4, i64 51932
  %125 = load i16, ptr %124, align 1, !alias.scope !2775
  %126 = zext i16 %125 to i32
  %127 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  store i32 %126, ptr %127, align 1, !alias.scope !2778
  %128 = getelementptr inbounds nuw i8, ptr %4, i64 49796
  store i32 13, ptr %128, align 1, !alias.scope !2781
  %129 = getelementptr inbounds nuw i8, ptr %4, i64 49796
  %130 = load i32, ptr %129, align 1, !alias.scope !2784
  %131 = and i32 %130, 255
  store i32 %131, ptr %129, align 1, !alias.scope !2787
  %132 = getelementptr inbounds nuw i8, ptr %4, i64 49796
  %133 = load i32, ptr %132, align 1, !alias.scope !2790
  %134 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %135 = load i32, ptr %134, align 1, !alias.scope !2793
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
  store i32 %173, ptr %134, align 1, !alias.scope !2796
  store i32 %75, ptr %73, align 1, !alias.scope !2799
  %174 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %175 = load i32, ptr %174, align 1, !alias.scope !2802
  %176 = zext i32 %175 to i64
  %177 = add nuw nsw i64 %176, 2
  %178 = getelementptr inbounds nuw i8, ptr %4, i64 32860
  %179 = load i32, ptr %178, align 1, !alias.scope !2805
  %180 = zext i32 %179 to i64
  %181 = icmp samesign ugt i64 %177, %180
  br i1 %181, label %inst_0x1dba.i2.i, label %Handler_0x1d90.exit3.i

inst_0x1dba.i2.i:                                 ; preds = %Handler_0x1a30.exit1.i
  tail call void @exit(i32 1) #15, !noalias !2808
  unreachable

Handler_0x1d90.exit3.i:                           ; preds = %Handler_0x1a30.exit1.i
  %182 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %183 = load i32, ptr %182, align 1, !alias.scope !2811
  %184 = zext i32 %183 to i64
  %185 = getelementptr inbounds nuw i8, ptr %4, i64 32184
  %186 = load i64, ptr %185, align 1, !alias.scope !2814
  %187 = getelementptr i8, ptr %4, i64 %186
  %188 = getelementptr i8, ptr %187, i64 %184
  %189 = load i8, ptr %188, align 1, !alias.scope !2817
  %190 = zext i8 %189 to i32
  %191 = getelementptr inbounds nuw i8, ptr %4, i64 49800
  store i32 %190, ptr %191, align 1, !alias.scope !2820
  %192 = getelementptr inbounds nuw i8, ptr %4, i64 49812
  %193 = getelementptr inbounds nuw i8, ptr %4, i64 49812
  %194 = load i32, ptr %193, align 1, !alias.scope !2823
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
  %235 = load i32, ptr %234, align 1, !alias.scope !2826
  %236 = zext i32 %235 to i64
  %237 = getelementptr i8, ptr %187, i64 %236
  %238 = load i8, ptr %237, align 1, !alias.scope !2829
  %239 = zext i8 %238 to i32
  store i32 %239, ptr %234, align 1, !alias.scope !2832
  store i32 8, ptr %192, align 1, !alias.scope !2835
  %240 = zext i32 %232 to i64
  %241 = getelementptr inbounds nuw i8, ptr %4, i64 32144
  %242 = load i64, ptr %241, align 1, !alias.scope !2838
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
  store i32 %281, ptr %233, align 1, !alias.scope !2841
  %282 = getelementptr inbounds nuw i8, ptr %4, i64 49800
  %283 = load i32, ptr %282, align 1, !alias.scope !2844
  %284 = zext i32 %283 to i64
  %285 = getelementptr inbounds nuw i8, ptr %4, i64 32120
  %286 = load i64, ptr %285, align 1, !alias.scope !2847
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
  store i32 %325, ptr %282, align 1, !alias.scope !2850
  %326 = getelementptr inbounds nuw i8, ptr %4, i64 49800
  %327 = load i32, ptr %326, align 1, !alias.scope !2853
  %328 = and i32 %327, 255
  %329 = getelementptr inbounds nuw i8, ptr %4, i64 49800
  %330 = load i16, ptr %329, align 1, !alias.scope !2856
  %331 = icmp eq i16 %330, 0
  %332 = zext i1 %331 to i8
  %333 = getelementptr inbounds nuw i8, ptr %4, i64 51938
  store i8 %332, ptr %333, align 1, !alias.scope !2859
  %334 = load i32, ptr %329, align 1, !alias.scope !2862
  %335 = lshr i32 %334, 15
  %336 = trunc i32 %335 to i8
  %337 = and i8 %336, 1
  %338 = getelementptr inbounds nuw i8, ptr %4, i64 51936
  store i8 %337, ptr %338, align 1, !alias.scope !2865
  store i32 %328, ptr %326, align 1, !alias.scope !2868
  %339 = getelementptr inbounds nuw i8, ptr %4, i64 49800
  %340 = load i32, ptr %339, align 1, !alias.scope !2871
  %341 = trunc i32 %340 to i16
  %342 = getelementptr inbounds nuw i8, ptr %4, i64 51920
  store i16 %341, ptr %342, align 1, !alias.scope !2874
  %343 = load i16, ptr %7, align 1, !alias.scope !2877
  %344 = zext i16 %343 to i32
  store i32 %344, ptr %10, align 1, !alias.scope !2880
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
  %383 = load i64, ptr %66, align 1, !alias.scope !2883
  %384 = load i32, ptr %68, align 1, !alias.scope !2886
  %385 = trunc i32 %384 to i16
  %386 = getelementptr inbounds nuw i8, ptr %4, i64 %383
  store i16 %385, ptr %386, align 1, !alias.scope !2889
  store i32 0, ptr %72, align 1, !alias.scope !2892
  store i32 %75, ptr %73, align 1, !alias.scope !2895
  %387 = getelementptr inbounds nuw i8, ptr %4, i64 51918
  store i16 %78, ptr %387, align 1, !alias.scope !2898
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
  %421 = getelementptr inbounds nuw i8, ptr %4, i64 31992
  %422 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %423 = getelementptr inbounds nuw i8, ptr %4, i64 51906
  %424 = getelementptr inbounds nuw i8, ptr %4, i64 48812
  %425 = getelementptr inbounds nuw i8, ptr %4, i64 48814
  %426 = getelementptr inbounds nuw i8, ptr %4, i64 45721
  %427 = getelementptr inbounds nuw i8, ptr %4, i64 45723
  %428 = getelementptr inbounds nuw i8, ptr %4, i64 42508
  %429 = getelementptr inbounds nuw i8, ptr %4, i64 45717
  %430 = getelementptr inbounds nuw i8, ptr %4, i64 51908
  %431 = getelementptr inbounds nuw i8, ptr %4, i64 32896
  %432 = getelementptr inbounds nuw i8, ptr %4, i64 48708
  %433 = getelementptr inbounds nuw i8, ptr %4, i64 51904
  %434 = getelementptr inbounds nuw i8, ptr %4, i64 29984
  %435 = getelementptr inbounds nuw i8, ptr %4, i64 32870
  %436 = getelementptr inbounds nuw i8, ptr %4, i64 32040
  %437 = getelementptr inbounds nuw i8, ptr %4, i64 51936
  %438 = getelementptr inbounds nuw i8, ptr %4, i64 51937
  %439 = getelementptr inbounds nuw i8, ptr %4, i64 51938
  %440 = getelementptr inbounds nuw i8, ptr %4, i64 49812
  %441 = getelementptr inbounds nuw i8, ptr %4, i64 49812
  %442 = getelementptr inbounds nuw i8, ptr %4, i64 49312
  br label %block_0xc.i

block_0xc.i:                                      ; preds = %__block_stub_0.4.exit, %__block_stub_0.1.exit
  %443 = phi i32 [ %2784, %__block_stub_0.4.exit ], [ %75, %__block_stub_0.1.exit ]
  %444 = phi i32 [ %2878, %__block_stub_0.4.exit ], [ %173, %__block_stub_0.1.exit ]
  %445 = phi i32 [ %2733, %__block_stub_0.4.exit ], [ %64, %__block_stub_0.1.exit ]
  %446 = phi i32 [ %2732, %__block_stub_0.4.exit ], [ %62, %__block_stub_0.1.exit ]
  %447 = phi i32 [ %2731, %__block_stub_0.4.exit ], [ %60, %__block_stub_0.1.exit ]
  %448 = phi i64 [ %2690, %__block_stub_0.4.exit ], [ %18, %__block_stub_0.1.exit ]
  %449 = phi i32 [ %2995, %__block_stub_0.4.exit ], [ %382, %__block_stub_0.1.exit ]
  %450 = phi i32 [ %2687, %__block_stub_0.4.exit ], [ %13, %__block_stub_0.1.exit ]
  %451 = phi i64 [ %2683, %__block_stub_0.4.exit ], [ %6, %__block_stub_0.1.exit ]
  store i16 7, ptr %0, align 2, !alias.scope !2745
  store i16 14, ptr %1, align 2, !alias.scope !2745
  store i16 66, ptr %2, align 2, !alias.scope !2745
  store i16 3, ptr %3, align 2, !alias.scope !2745
  store i16 12, ptr %4, align 2, !alias.scope !2745
  %452 = getelementptr inbounds nuw i8, ptr %4, i64 %451
  %453 = load i16, ptr %452, align 1, !alias.scope !2901
  %454 = zext i16 %453 to i32
  store i32 %454, ptr %10, align 1, !alias.scope !2904
  store i32 3, ptr %11, align 1, !alias.scope !2907
  %455 = zext i32 %449 to i64
  %456 = add i64 %448, -6368
  %457 = tail call i64 @llvm.fshl.i64(i64 %456, i64 %456, i64 60)
  switch i64 %457, label %493 [
    i64 0, label %458
    i64 1, label %460
    i64 2, label %462
    i64 3, label %464
    i64 4, label %466
    i64 5, label %468
    i64 6, label %471
    i64 7, label %482
  ]

458:                                              ; preds = %block_0xc.i
  %459 = add i32 %450, %449
  br label %Handler_0x1a30.exit.i6

460:                                              ; preds = %block_0xc.i
  %461 = sub i32 %449, %450
  br label %Handler_0x1a30.exit.i6

462:                                              ; preds = %block_0xc.i
  %463 = and i32 %450, %449
  br label %Handler_0x1a30.exit.i6

464:                                              ; preds = %block_0xc.i
  %465 = or i32 %450, %449
  br label %Handler_0x1a30.exit.i6

466:                                              ; preds = %block_0xc.i
  %467 = xor i32 %450, %449
  br label %Handler_0x1a30.exit.i6

468:                                              ; preds = %block_0xc.i
  %469 = and i32 %449, 65535
  %470 = xor i32 %469, 65535
  br label %Handler_0x1a30.exit.i6

471:                                              ; preds = %block_0xc.i
  %472 = and i32 %450, 15
  %473 = trunc nuw nsw i32 %472 to i8
  switch i8 %473, label %474 [
    i8 0, label %Handler_0x1a30.exit.i6
    i8 1, label %479
  ]

474:                                              ; preds = %471
  %475 = add nsw i32 %472, -1
  %476 = zext nneg i32 %475 to i64
  %477 = shl nuw nsw i64 %455, %476
  %478 = trunc i64 %477 to i32
  br label %479

479:                                              ; preds = %474, %471
  %480 = phi i32 [ %478, %474 ], [ %449, %471 ]
  %481 = shl i32 %480, 1
  br label %Handler_0x1a30.exit.i6

482:                                              ; preds = %block_0xc.i
  %483 = and i32 %450, 15
  %484 = trunc nuw nsw i32 %483 to i8
  switch i8 %484, label %487 [
    i8 0, label %Handler_0x1a30.exit.i6
    i8 1, label %485
  ]

485:                                              ; preds = %482
  %486 = lshr i32 %449, 1
  br label %Handler_0x1a30.exit.i6

487:                                              ; preds = %482
  %488 = add nsw i32 %483, -1
  %489 = zext nneg i32 %488 to i64
  %490 = lshr i64 %455, %489
  %491 = lshr i64 %490, 1
  %492 = trunc nuw nsw i64 %491 to i32
  br label %Handler_0x1a30.exit.i6

493:                                              ; preds = %block_0xc.i
  unreachable

Handler_0x1a30.exit.i6:                           ; preds = %487, %485, %482, %479, %471, %468, %466, %464, %462, %460, %458
  %494 = phi i32 [ %486, %485 ], [ %459, %458 ], [ %461, %460 ], [ %463, %462 ], [ %465, %464 ], [ %467, %466 ], [ %470, %468 ], [ %449, %471 ], [ %481, %479 ], [ %449, %482 ], [ %492, %487 ]
  store i32 %494, ptr %14, align 1, !alias.scope !2910
  store i32 %447, ptr %58, align 1, !alias.scope !2913
  %495 = icmp ugt i32 %446, %445
  br i1 %495, label %inst_0x1dba.i.i13, label %Handler_0x1d90.exit.i7

inst_0x1dba.i.i13:                                ; preds = %Handler_0x1a30.exit.i6
  tail call void @exit(i32 1) #15
  unreachable

Handler_0x1d90.exit.i7:                           ; preds = %Handler_0x1a30.exit.i6
  %496 = load i64, ptr %66, align 1, !alias.scope !2916
  %497 = load i32, ptr %68, align 1, !alias.scope !2919
  %498 = trunc i32 %497 to i16
  %499 = getelementptr inbounds nuw i8, ptr %4, i64 %496
  store i16 %498, ptr %499, align 1, !alias.scope !2922
  %500 = load i16, ptr %452, align 1, !alias.scope !2925
  %501 = zext i16 %500 to i32
  store i32 %501, ptr %388, align 1, !alias.scope !2928
  %502 = load i64, ptr %389, align 1, !alias.scope !2931
  %503 = getelementptr inbounds nuw i8, ptr %4, i64 %502
  %504 = load i16, ptr %503, align 1, !alias.scope !2934
  %505 = zext i16 %504 to i32
  store i32 %505, ptr %390, align 1, !alias.scope !2937
  store i32 2, ptr %192, align 1, !alias.scope !2940
  %506 = load i32, ptr %193, align 1, !alias.scope !2943
  %507 = load i32, ptr %391, align 1, !alias.scope !2946
  %508 = zext i32 %507 to i64
  %509 = load i64, ptr %392, align 1, !alias.scope !2949
  %510 = add i64 %509, -6368
  %511 = tail call i64 @llvm.fshl.i64(i64 %510, i64 %510, i64 60)
  switch i64 %511, label %547 [
    i64 0, label %512
    i64 1, label %514
    i64 2, label %516
    i64 3, label %518
    i64 4, label %520
    i64 5, label %522
    i64 6, label %525
    i64 7, label %536
  ]

512:                                              ; preds = %Handler_0x1d90.exit.i7
  %513 = add i32 %507, %506
  br label %Handler_0x1a30.exit1.i8

514:                                              ; preds = %Handler_0x1d90.exit.i7
  %515 = sub i32 %507, %506
  br label %Handler_0x1a30.exit1.i8

516:                                              ; preds = %Handler_0x1d90.exit.i7
  %517 = and i32 %507, %506
  br label %Handler_0x1a30.exit1.i8

518:                                              ; preds = %Handler_0x1d90.exit.i7
  %519 = or i32 %507, %506
  br label %Handler_0x1a30.exit1.i8

520:                                              ; preds = %Handler_0x1d90.exit.i7
  %521 = xor i32 %507, %506
  br label %Handler_0x1a30.exit1.i8

522:                                              ; preds = %Handler_0x1d90.exit.i7
  %523 = and i32 %507, 65535
  %524 = xor i32 %523, 65535
  br label %Handler_0x1a30.exit1.i8

525:                                              ; preds = %Handler_0x1d90.exit.i7
  %526 = and i32 %506, 15
  %527 = trunc nuw nsw i32 %526 to i8
  switch i8 %527, label %528 [
    i8 0, label %Handler_0x1a30.exit1.i8
    i8 1, label %533
  ]

528:                                              ; preds = %525
  %529 = add nsw i32 %526, -1
  %530 = zext nneg i32 %529 to i64
  %531 = shl nuw nsw i64 %508, %530
  %532 = trunc i64 %531 to i32
  br label %533

533:                                              ; preds = %528, %525
  %534 = phi i32 [ %532, %528 ], [ %507, %525 ]
  %535 = shl i32 %534, 1
  br label %Handler_0x1a30.exit1.i8

536:                                              ; preds = %Handler_0x1d90.exit.i7
  %537 = and i32 %506, 15
  %538 = trunc nuw nsw i32 %537 to i8
  switch i8 %538, label %541 [
    i8 0, label %Handler_0x1a30.exit1.i8
    i8 1, label %539
  ]

539:                                              ; preds = %536
  %540 = lshr i32 %507, 1
  br label %Handler_0x1a30.exit1.i8

541:                                              ; preds = %536
  %542 = add nsw i32 %537, -1
  %543 = zext nneg i32 %542 to i64
  %544 = lshr i64 %508, %543
  %545 = lshr i64 %544, 1
  %546 = trunc nuw nsw i64 %545 to i32
  br label %Handler_0x1a30.exit1.i8

547:                                              ; preds = %Handler_0x1d90.exit.i7
  unreachable

Handler_0x1a30.exit1.i8:                          ; preds = %541, %539, %536, %533, %525, %522, %520, %518, %516, %514, %512
  %548 = phi i32 [ %540, %539 ], [ %513, %512 ], [ %515, %514 ], [ %517, %516 ], [ %519, %518 ], [ %521, %520 ], [ %524, %522 ], [ %507, %525 ], [ %535, %533 ], [ %507, %536 ], [ %546, %541 ]
  store i32 %548, ptr %391, align 1, !alias.scope !2952
  %549 = load i32, ptr %393, align 1, !alias.scope !2955
  %550 = and i32 %549, 255
  store i32 %550, ptr %393, align 1, !alias.scope !2958
  %551 = load i32, ptr %394, align 1, !alias.scope !2961
  %552 = zext i32 %551 to i64
  %553 = add nuw nsw i64 %552, 2
  %554 = load i32, ptr %395, align 1, !alias.scope !2964
  %555 = zext i32 %554 to i64
  %556 = icmp samesign ugt i64 %553, %555
  br i1 %556, label %inst_0x1dba.i2.i12, label %Handler_0x1d90.exit3.i9

inst_0x1dba.i2.i12:                               ; preds = %Handler_0x1a30.exit1.i8
  tail call void @exit(i32 1) #15
  unreachable

Handler_0x1d90.exit3.i9:                          ; preds = %Handler_0x1a30.exit1.i8
  %557 = load i64, ptr %396, align 1, !alias.scope !2967
  %558 = load i32, ptr %397, align 1, !alias.scope !2970
  %559 = zext i32 %558 to i64
  %560 = load i32, ptr %398, align 1, !alias.scope !2973
  %561 = trunc i32 %560 to i8
  %562 = getelementptr i8, ptr %4, i64 %557
  %563 = getelementptr i8, ptr %562, i64 %559
  store i8 %561, ptr %563, align 1, !alias.scope !2976
  %564 = zext i32 %548 to i64
  switch i64 %457, label %600 [
    i64 0, label %565
    i64 1, label %567
    i64 2, label %569
    i64 3, label %571
    i64 4, label %573
    i64 5, label %575
    i64 6, label %578
    i64 7, label %589
  ]

565:                                              ; preds = %Handler_0x1d90.exit3.i9
  %566 = add i32 %548, %506
  br label %Handler_0x1a30.exit4.i10

567:                                              ; preds = %Handler_0x1d90.exit3.i9
  %568 = sub i32 %548, %506
  br label %Handler_0x1a30.exit4.i10

569:                                              ; preds = %Handler_0x1d90.exit3.i9
  %570 = and i32 %548, %506
  br label %Handler_0x1a30.exit4.i10

571:                                              ; preds = %Handler_0x1d90.exit3.i9
  %572 = or i32 %548, %506
  br label %Handler_0x1a30.exit4.i10

573:                                              ; preds = %Handler_0x1d90.exit3.i9
  %574 = xor i32 %548, %506
  br label %Handler_0x1a30.exit4.i10

575:                                              ; preds = %Handler_0x1d90.exit3.i9
  %576 = and i32 %548, 65535
  %577 = xor i32 %576, 65535
  br label %Handler_0x1a30.exit4.i10

578:                                              ; preds = %Handler_0x1d90.exit3.i9
  %579 = and i32 %506, 15
  %580 = trunc nuw nsw i32 %579 to i8
  switch i8 %580, label %581 [
    i8 0, label %Handler_0x1a30.exit4.i10
    i8 1, label %586
  ]

581:                                              ; preds = %578
  %582 = add nsw i32 %579, -1
  %583 = zext nneg i32 %582 to i64
  %584 = shl nuw nsw i64 %564, %583
  %585 = trunc i64 %584 to i32
  br label %586

586:                                              ; preds = %581, %578
  %587 = phi i32 [ %585, %581 ], [ %548, %578 ]
  %588 = shl i32 %587, 1
  br label %Handler_0x1a30.exit4.i10

589:                                              ; preds = %Handler_0x1d90.exit3.i9
  %590 = and i32 %506, 15
  %591 = trunc nuw nsw i32 %590 to i8
  switch i8 %591, label %594 [
    i8 0, label %Handler_0x1a30.exit4.i10
    i8 1, label %592
  ]

592:                                              ; preds = %589
  %593 = lshr i32 %548, 1
  br label %Handler_0x1a30.exit4.i10

594:                                              ; preds = %589
  %595 = add nsw i32 %590, -1
  %596 = zext nneg i32 %595 to i64
  %597 = lshr i64 %564, %596
  %598 = lshr i64 %597, 1
  %599 = trunc nuw nsw i64 %598 to i32
  br label %Handler_0x1a30.exit4.i10

600:                                              ; preds = %Handler_0x1d90.exit3.i9
  unreachable

Handler_0x1a30.exit4.i10:                         ; preds = %594, %592, %589, %586, %578, %575, %573, %571, %569, %567, %565
  %601 = phi i32 [ %593, %592 ], [ %566, %565 ], [ %568, %567 ], [ %570, %569 ], [ %572, %571 ], [ %574, %573 ], [ %577, %575 ], [ %548, %578 ], [ %588, %586 ], [ %548, %589 ], [ %599, %594 ]
  store i32 %601, ptr %233, align 1, !alias.scope !2979
  store i32 8, ptr %192, align 1, !alias.scope !2982
  %602 = zext i32 %444 to i64
  %603 = load i64, ptr %399, align 1, !alias.scope !2985
  %604 = add i64 %603, -6368
  %605 = tail call i64 @llvm.fshl.i64(i64 %604, i64 %604, i64 60)
  switch i64 %605, label %641 [
    i64 0, label %606
    i64 1, label %608
    i64 2, label %610
    i64 3, label %612
    i64 4, label %614
    i64 5, label %616
    i64 6, label %619
    i64 7, label %630
  ]

606:                                              ; preds = %Handler_0x1a30.exit4.i10
  %607 = add i32 %506, %444
  br label %Handler_0x1a30.exit5.i11

608:                                              ; preds = %Handler_0x1a30.exit4.i10
  %609 = sub i32 %444, %506
  br label %Handler_0x1a30.exit5.i11

610:                                              ; preds = %Handler_0x1a30.exit4.i10
  %611 = and i32 %506, %444
  br label %Handler_0x1a30.exit5.i11

612:                                              ; preds = %Handler_0x1a30.exit4.i10
  %613 = or i32 %506, %444
  br label %Handler_0x1a30.exit5.i11

614:                                              ; preds = %Handler_0x1a30.exit4.i10
  %615 = xor i32 %506, %444
  br label %Handler_0x1a30.exit5.i11

616:                                              ; preds = %Handler_0x1a30.exit4.i10
  %617 = and i32 %444, 65535
  %618 = xor i32 %617, 65535
  br label %Handler_0x1a30.exit5.i11

619:                                              ; preds = %Handler_0x1a30.exit4.i10
  %620 = and i32 %506, 15
  %621 = trunc nuw nsw i32 %620 to i8
  switch i8 %621, label %622 [
    i8 0, label %Handler_0x1a30.exit5.i11
    i8 1, label %627
  ]

622:                                              ; preds = %619
  %623 = add nsw i32 %620, -1
  %624 = zext nneg i32 %623 to i64
  %625 = shl nuw nsw i64 %602, %624
  %626 = trunc i64 %625 to i32
  br label %627

627:                                              ; preds = %622, %619
  %628 = phi i32 [ %626, %622 ], [ %444, %619 ]
  %629 = shl i32 %628, 1
  br label %Handler_0x1a30.exit5.i11

630:                                              ; preds = %Handler_0x1a30.exit4.i10
  %631 = and i32 %506, 15
  %632 = trunc nuw nsw i32 %631 to i8
  switch i8 %632, label %635 [
    i8 0, label %Handler_0x1a30.exit5.i11
    i8 1, label %633
  ]

633:                                              ; preds = %630
  %634 = lshr i32 %444, 1
  br label %Handler_0x1a30.exit5.i11

635:                                              ; preds = %630
  %636 = add nsw i32 %631, -1
  %637 = zext nneg i32 %636 to i64
  %638 = lshr i64 %602, %637
  %639 = lshr i64 %638, 1
  %640 = trunc nuw nsw i64 %639 to i32
  br label %Handler_0x1a30.exit5.i11

641:                                              ; preds = %Handler_0x1a30.exit4.i10
  unreachable

Handler_0x1a30.exit5.i11:                         ; preds = %635, %633, %630, %627, %619, %616, %614, %612, %610, %608, %606
  %642 = phi i32 [ %634, %633 ], [ %607, %606 ], [ %609, %608 ], [ %611, %610 ], [ %613, %612 ], [ %615, %614 ], [ %618, %616 ], [ %444, %619 ], [ %629, %627 ], [ %444, %630 ], [ %640, %635 ]
  store i32 %642, ptr %193, align 1, !alias.scope !2988
  %643 = load i64, ptr %396, align 1, !alias.scope !2991
  %644 = load i32, ptr %400, align 1, !alias.scope !2994
  %645 = zext i32 %644 to i64
  %646 = load i32, ptr %401, align 1, !alias.scope !2997
  %647 = trunc i32 %646 to i8
  %648 = getelementptr i8, ptr %4, i64 %643
  %649 = getelementptr i8, ptr %648, i64 %645
  store i8 %647, ptr %649, align 1, !alias.scope !3000
  %650 = load i64, ptr %402, align 1, !alias.scope !3003
  %651 = load i32, ptr %403, align 1, !alias.scope !3006
  %652 = trunc i32 %651 to i16
  %653 = getelementptr inbounds nuw i8, ptr %4, i64 %650
  store i16 %652, ptr %653, align 1, !alias.scope !3009
  %654 = load i16, ptr %452, align 1, !alias.scope !3012
  %655 = zext i16 %654 to i32
  store i32 %655, ptr %10, align 1, !alias.scope !3015
  store i32 66, ptr %11, align 1, !alias.scope !3018
  %656 = zext i32 %494 to i64
  switch i64 %457, label %692 [
    i64 0, label %657
    i64 1, label %659
    i64 2, label %661
    i64 3, label %663
    i64 4, label %665
    i64 5, label %667
    i64 6, label %670
    i64 7, label %681
  ]

657:                                              ; preds = %Handler_0x1a30.exit5.i11
  %658 = add i32 %494, %450
  br label %Handler_0x1a30.exit6.i

659:                                              ; preds = %Handler_0x1a30.exit5.i11
  %660 = sub i32 %494, %450
  br label %Handler_0x1a30.exit6.i

661:                                              ; preds = %Handler_0x1a30.exit5.i11
  %662 = and i32 %494, %450
  br label %Handler_0x1a30.exit6.i

663:                                              ; preds = %Handler_0x1a30.exit5.i11
  %664 = or i32 %494, %450
  br label %Handler_0x1a30.exit6.i

665:                                              ; preds = %Handler_0x1a30.exit5.i11
  %666 = xor i32 %494, %450
  br label %Handler_0x1a30.exit6.i

667:                                              ; preds = %Handler_0x1a30.exit5.i11
  %668 = and i32 %494, 65535
  %669 = xor i32 %668, 65535
  br label %Handler_0x1a30.exit6.i

670:                                              ; preds = %Handler_0x1a30.exit5.i11
  %671 = and i32 %450, 15
  %672 = trunc nuw nsw i32 %671 to i8
  switch i8 %672, label %673 [
    i8 0, label %Handler_0x1a30.exit6.i
    i8 1, label %678
  ]

673:                                              ; preds = %670
  %674 = add nsw i32 %671, -1
  %675 = zext nneg i32 %674 to i64
  %676 = shl nuw nsw i64 %656, %675
  %677 = trunc i64 %676 to i32
  br label %678

678:                                              ; preds = %673, %670
  %679 = phi i32 [ %677, %673 ], [ %494, %670 ]
  %680 = shl i32 %679, 1
  br label %Handler_0x1a30.exit6.i

681:                                              ; preds = %Handler_0x1a30.exit5.i11
  %682 = and i32 %450, 15
  %683 = trunc nuw nsw i32 %682 to i8
  switch i8 %683, label %686 [
    i8 0, label %Handler_0x1a30.exit6.i
    i8 1, label %684
  ]

684:                                              ; preds = %681
  %685 = lshr i32 %494, 1
  br label %Handler_0x1a30.exit6.i

686:                                              ; preds = %681
  %687 = add nsw i32 %682, -1
  %688 = zext nneg i32 %687 to i64
  %689 = lshr i64 %656, %688
  %690 = lshr i64 %689, 1
  %691 = trunc nuw nsw i64 %690 to i32
  br label %Handler_0x1a30.exit6.i

692:                                              ; preds = %Handler_0x1a30.exit5.i11
  unreachable

Handler_0x1a30.exit6.i:                           ; preds = %686, %684, %681, %678, %670, %667, %665, %663, %661, %659, %657
  %693 = phi i32 [ %685, %684 ], [ %658, %657 ], [ %660, %659 ], [ %662, %661 ], [ %664, %663 ], [ %666, %665 ], [ %669, %667 ], [ %494, %670 ], [ %680, %678 ], [ %494, %681 ], [ %691, %686 ]
  store i32 %693, ptr %14, align 1, !alias.scope !3021
  store i32 %447, ptr %58, align 1, !alias.scope !3024
  %694 = icmp ult i32 %446, %445
  br i1 %694, label %__block_stub_0.22.exit, label %inst_0x1dba.i7.i

inst_0x1dba.i7.i:                                 ; preds = %Handler_0x1a30.exit6.i
  tail call void @exit(i32 1) #15
  unreachable

__block_stub_0.22.exit:                           ; preds = %Handler_0x1a30.exit6.i
  %695 = load i64, ptr %66, align 1, !alias.scope !3027
  %696 = load i32, ptr %68, align 1, !alias.scope !3030
  %697 = trunc i32 %696 to i16
  %698 = getelementptr inbounds nuw i8, ptr %4, i64 %695
  store i16 %697, ptr %698, align 1, !alias.scope !3033
  store i16 12, ptr %0, align 2, !alias.scope !2745
  store i16 14, ptr %1, align 2, !alias.scope !2745
  store i16 66, ptr %2, align 2, !alias.scope !2745
  store i16 2, ptr %3, align 2, !alias.scope !2745
  store i16 81, ptr %4, align 2, !alias.scope !2745
  %699 = load i16, ptr %452, align 1, !alias.scope !3036
  %700 = zext i16 %699 to i32
  store i32 %700, ptr %10, align 1, !alias.scope !3039
  store i32 2, ptr %11, align 1, !alias.scope !3042
  %701 = zext i32 %693 to i64
  switch i64 %457, label %737 [
    i64 0, label %702
    i64 1, label %704
    i64 2, label %706
    i64 3, label %708
    i64 4, label %710
    i64 5, label %712
    i64 6, label %715
    i64 7, label %726
  ]

702:                                              ; preds = %__block_stub_0.22.exit
  %703 = add i32 %693, %450
  br label %Handler_0x1d90.exit.i15

704:                                              ; preds = %__block_stub_0.22.exit
  %705 = sub i32 %693, %450
  br label %Handler_0x1d90.exit.i15

706:                                              ; preds = %__block_stub_0.22.exit
  %707 = and i32 %693, %450
  br label %Handler_0x1d90.exit.i15

708:                                              ; preds = %__block_stub_0.22.exit
  %709 = or i32 %693, %450
  br label %Handler_0x1d90.exit.i15

710:                                              ; preds = %__block_stub_0.22.exit
  %711 = xor i32 %693, %450
  br label %Handler_0x1d90.exit.i15

712:                                              ; preds = %__block_stub_0.22.exit
  %713 = and i32 %693, 65535
  %714 = xor i32 %713, 65535
  br label %Handler_0x1d90.exit.i15

715:                                              ; preds = %__block_stub_0.22.exit
  %716 = and i32 %450, 15
  %717 = trunc nuw nsw i32 %716 to i8
  switch i8 %717, label %718 [
    i8 0, label %Handler_0x1d90.exit.i15
    i8 1, label %723
  ]

718:                                              ; preds = %715
  %719 = add nsw i32 %716, -1
  %720 = zext nneg i32 %719 to i64
  %721 = shl nuw nsw i64 %701, %720
  %722 = trunc i64 %721 to i32
  br label %723

723:                                              ; preds = %718, %715
  %724 = phi i32 [ %722, %718 ], [ %693, %715 ]
  %725 = shl i32 %724, 1
  br label %Handler_0x1d90.exit.i15

726:                                              ; preds = %__block_stub_0.22.exit
  %727 = and i32 %450, 15
  %728 = trunc nuw nsw i32 %727 to i8
  switch i8 %728, label %731 [
    i8 0, label %Handler_0x1d90.exit.i15
    i8 1, label %729
  ]

729:                                              ; preds = %726
  %730 = lshr i32 %693, 1
  br label %Handler_0x1d90.exit.i15

731:                                              ; preds = %726
  %732 = add nsw i32 %727, -1
  %733 = zext nneg i32 %732 to i64
  %734 = lshr i64 %701, %733
  %735 = lshr i64 %734, 1
  %736 = trunc nuw nsw i64 %735 to i32
  br label %Handler_0x1d90.exit.i15

737:                                              ; preds = %__block_stub_0.22.exit
  unreachable

Handler_0x1d90.exit.i15:                          ; preds = %702, %704, %706, %708, %710, %712, %715, %723, %726, %729, %731
  %738 = phi i32 [ %730, %729 ], [ %703, %702 ], [ %705, %704 ], [ %707, %706 ], [ %709, %708 ], [ %711, %710 ], [ %714, %712 ], [ %693, %715 ], [ %725, %723 ], [ %693, %726 ], [ %736, %731 ]
  store i32 %738, ptr %14, align 1, !alias.scope !3045
  store i32 %447, ptr %58, align 1, !alias.scope !3048
  %739 = load i64, ptr %66, align 1, !alias.scope !3051
  %740 = load i32, ptr %68, align 1, !alias.scope !3054
  %741 = trunc i32 %740 to i16
  %742 = getelementptr inbounds nuw i8, ptr %4, i64 %739
  store i16 %741, ptr %742, align 1, !alias.scope !3057
  %743 = load i16, ptr %404, align 1, !alias.scope !3060
  %744 = zext i16 %743 to i32
  %745 = load i16, ptr %503, align 1, !alias.scope !3063
  %746 = zext i16 %745 to i32
  store i32 %746, ptr %390, align 1, !alias.scope !3066
  switch i64 %511, label %782 [
    i64 0, label %747
    i64 1, label %749
    i64 2, label %751
    i64 3, label %753
    i64 4, label %755
    i64 5, label %757
    i64 6, label %760
    i64 7, label %771
  ]

747:                                              ; preds = %Handler_0x1d90.exit.i15
  %748 = add i32 %642, %548
  br label %Handler_0x1d90.exit3.i17

749:                                              ; preds = %Handler_0x1d90.exit.i15
  %750 = sub i32 %548, %642
  br label %Handler_0x1d90.exit3.i17

751:                                              ; preds = %Handler_0x1d90.exit.i15
  %752 = and i32 %642, %548
  br label %Handler_0x1d90.exit3.i17

753:                                              ; preds = %Handler_0x1d90.exit.i15
  %754 = or i32 %642, %548
  br label %Handler_0x1d90.exit3.i17

755:                                              ; preds = %Handler_0x1d90.exit.i15
  %756 = xor i32 %642, %548
  br label %Handler_0x1d90.exit3.i17

757:                                              ; preds = %Handler_0x1d90.exit.i15
  %758 = and i32 %548, 65535
  %759 = xor i32 %758, 65535
  br label %Handler_0x1d90.exit3.i17

760:                                              ; preds = %Handler_0x1d90.exit.i15
  %761 = and i32 %642, 15
  %762 = trunc nuw nsw i32 %761 to i8
  switch i8 %762, label %763 [
    i8 0, label %Handler_0x1d90.exit3.i17
    i8 1, label %768
  ]

763:                                              ; preds = %760
  %764 = add nsw i32 %761, -1
  %765 = zext nneg i32 %764 to i64
  %766 = shl nuw nsw i64 %564, %765
  %767 = trunc i64 %766 to i32
  br label %768

768:                                              ; preds = %763, %760
  %769 = phi i32 [ %767, %763 ], [ %548, %760 ]
  %770 = shl i32 %769, 1
  br label %Handler_0x1d90.exit3.i17

771:                                              ; preds = %Handler_0x1d90.exit.i15
  %772 = and i32 %642, 15
  %773 = trunc nuw nsw i32 %772 to i8
  switch i8 %773, label %776 [
    i8 0, label %Handler_0x1d90.exit3.i17
    i8 1, label %774
  ]

774:                                              ; preds = %771
  %775 = lshr i32 %548, 1
  br label %Handler_0x1d90.exit3.i17

776:                                              ; preds = %771
  %777 = add nsw i32 %772, -1
  %778 = zext nneg i32 %777 to i64
  %779 = lshr i64 %564, %778
  %780 = lshr i64 %779, 1
  %781 = trunc nuw nsw i64 %780 to i32
  br label %Handler_0x1d90.exit3.i17

782:                                              ; preds = %Handler_0x1d90.exit.i15
  unreachable

Handler_0x1d90.exit3.i17:                         ; preds = %747, %749, %751, %753, %755, %757, %760, %768, %771, %774, %776
  %783 = phi i32 [ %775, %774 ], [ %748, %747 ], [ %750, %749 ], [ %752, %751 ], [ %754, %753 ], [ %756, %755 ], [ %759, %757 ], [ %548, %760 ], [ %770, %768 ], [ %548, %771 ], [ %781, %776 ]
  store i32 %783, ptr %391, align 1, !alias.scope !3069
  store i32 %550, ptr %393, align 1, !alias.scope !3072
  %784 = load i64, ptr %396, align 1, !alias.scope !3075
  %785 = load i32, ptr %397, align 1, !alias.scope !3078
  %786 = zext i32 %785 to i64
  %787 = load i32, ptr %398, align 1, !alias.scope !3081
  %788 = trunc i32 %787 to i8
  %789 = getelementptr i8, ptr %4, i64 %784
  %790 = getelementptr i8, ptr %789, i64 %786
  store i8 %788, ptr %790, align 1, !alias.scope !3084
  %791 = zext i32 %783 to i64
  switch i64 %457, label %827 [
    i64 0, label %792
    i64 1, label %794
    i64 2, label %796
    i64 3, label %798
    i64 4, label %800
    i64 5, label %802
    i64 6, label %805
    i64 7, label %816
  ]

792:                                              ; preds = %Handler_0x1d90.exit3.i17
  %793 = add i32 %783, %642
  br label %Handler_0x1a30.exit4.i18

794:                                              ; preds = %Handler_0x1d90.exit3.i17
  %795 = sub i32 %783, %642
  br label %Handler_0x1a30.exit4.i18

796:                                              ; preds = %Handler_0x1d90.exit3.i17
  %797 = and i32 %783, %642
  br label %Handler_0x1a30.exit4.i18

798:                                              ; preds = %Handler_0x1d90.exit3.i17
  %799 = or i32 %783, %642
  br label %Handler_0x1a30.exit4.i18

800:                                              ; preds = %Handler_0x1d90.exit3.i17
  %801 = xor i32 %783, %642
  br label %Handler_0x1a30.exit4.i18

802:                                              ; preds = %Handler_0x1d90.exit3.i17
  %803 = and i32 %783, 65535
  %804 = xor i32 %803, 65535
  br label %Handler_0x1a30.exit4.i18

805:                                              ; preds = %Handler_0x1d90.exit3.i17
  %806 = and i32 %642, 15
  %807 = trunc nuw nsw i32 %806 to i8
  switch i8 %807, label %808 [
    i8 0, label %Handler_0x1a30.exit4.i18
    i8 1, label %813
  ]

808:                                              ; preds = %805
  %809 = add nsw i32 %806, -1
  %810 = zext nneg i32 %809 to i64
  %811 = shl nuw nsw i64 %791, %810
  %812 = trunc i64 %811 to i32
  br label %813

813:                                              ; preds = %808, %805
  %814 = phi i32 [ %812, %808 ], [ %783, %805 ]
  %815 = shl i32 %814, 1
  br label %Handler_0x1a30.exit4.i18

816:                                              ; preds = %Handler_0x1d90.exit3.i17
  %817 = and i32 %642, 15
  %818 = trunc nuw nsw i32 %817 to i8
  switch i8 %818, label %821 [
    i8 0, label %Handler_0x1a30.exit4.i18
    i8 1, label %819
  ]

819:                                              ; preds = %816
  %820 = lshr i32 %783, 1
  br label %Handler_0x1a30.exit4.i18

821:                                              ; preds = %816
  %822 = add nsw i32 %817, -1
  %823 = zext nneg i32 %822 to i64
  %824 = lshr i64 %791, %823
  %825 = lshr i64 %824, 1
  %826 = trunc nuw nsw i64 %825 to i32
  br label %Handler_0x1a30.exit4.i18

827:                                              ; preds = %Handler_0x1d90.exit3.i17
  unreachable

Handler_0x1a30.exit4.i18:                         ; preds = %821, %819, %816, %813, %805, %802, %800, %798, %796, %794, %792
  %828 = phi i32 [ %820, %819 ], [ %793, %792 ], [ %795, %794 ], [ %797, %796 ], [ %799, %798 ], [ %801, %800 ], [ %804, %802 ], [ %783, %805 ], [ %815, %813 ], [ %783, %816 ], [ %826, %821 ]
  store i32 %828, ptr %233, align 1, !alias.scope !3087
  store i32 8, ptr %192, align 1, !alias.scope !3090
  switch i64 %605, label %864 [
    i64 0, label %829
    i64 1, label %831
    i64 2, label %833
    i64 3, label %835
    i64 4, label %837
    i64 5, label %839
    i64 6, label %842
    i64 7, label %853
  ]

829:                                              ; preds = %Handler_0x1a30.exit4.i18
  %830 = add i32 %642, %444
  br label %__block_stub_0.12.exit

831:                                              ; preds = %Handler_0x1a30.exit4.i18
  %832 = sub i32 %444, %642
  br label %__block_stub_0.12.exit

833:                                              ; preds = %Handler_0x1a30.exit4.i18
  %834 = and i32 %642, %444
  br label %__block_stub_0.12.exit

835:                                              ; preds = %Handler_0x1a30.exit4.i18
  %836 = or i32 %642, %444
  br label %__block_stub_0.12.exit

837:                                              ; preds = %Handler_0x1a30.exit4.i18
  %838 = xor i32 %642, %444
  br label %__block_stub_0.12.exit

839:                                              ; preds = %Handler_0x1a30.exit4.i18
  %840 = and i32 %444, 65535
  %841 = xor i32 %840, 65535
  br label %__block_stub_0.12.exit

842:                                              ; preds = %Handler_0x1a30.exit4.i18
  %843 = and i32 %642, 15
  %844 = trunc nuw nsw i32 %843 to i8
  switch i8 %844, label %845 [
    i8 0, label %__block_stub_0.12.exit
    i8 1, label %850
  ]

845:                                              ; preds = %842
  %846 = add nsw i32 %843, -1
  %847 = zext nneg i32 %846 to i64
  %848 = shl nuw nsw i64 %602, %847
  %849 = trunc i64 %848 to i32
  br label %850

850:                                              ; preds = %845, %842
  %851 = phi i32 [ %849, %845 ], [ %444, %842 ]
  %852 = shl i32 %851, 1
  br label %__block_stub_0.12.exit

853:                                              ; preds = %Handler_0x1a30.exit4.i18
  %854 = and i32 %642, 15
  %855 = trunc nuw nsw i32 %854 to i8
  switch i8 %855, label %858 [
    i8 0, label %__block_stub_0.12.exit
    i8 1, label %856
  ]

856:                                              ; preds = %853
  %857 = lshr i32 %444, 1
  br label %__block_stub_0.12.exit

858:                                              ; preds = %853
  %859 = add nsw i32 %854, -1
  %860 = zext nneg i32 %859 to i64
  %861 = lshr i64 %602, %860
  %862 = lshr i64 %861, 1
  %863 = trunc nuw nsw i64 %862 to i32
  br label %__block_stub_0.12.exit

864:                                              ; preds = %Handler_0x1a30.exit4.i18
  unreachable

__block_stub_0.12.exit:                           ; preds = %829, %831, %833, %835, %837, %839, %842, %850, %853, %856, %858
  %865 = phi i32 [ %857, %856 ], [ %830, %829 ], [ %832, %831 ], [ %834, %833 ], [ %836, %835 ], [ %838, %837 ], [ %841, %839 ], [ %444, %842 ], [ %852, %850 ], [ %444, %853 ], [ %863, %858 ]
  store i32 %865, ptr %193, align 1, !alias.scope !3093
  %866 = load i64, ptr %396, align 1, !alias.scope !3096
  %867 = load i32, ptr %400, align 1, !alias.scope !3099
  %868 = zext i32 %867 to i64
  %869 = load i32, ptr %401, align 1, !alias.scope !3102
  %870 = trunc i32 %869 to i8
  %871 = getelementptr i8, ptr %4, i64 %866
  %872 = getelementptr i8, ptr %871, i64 %868
  store i8 %870, ptr %872, align 1, !alias.scope !3105
  %873 = load i64, ptr %402, align 1, !alias.scope !3108
  %874 = load i32, ptr %403, align 1, !alias.scope !3111
  %875 = trunc i32 %874 to i16
  %876 = getelementptr inbounds nuw i8, ptr %4, i64 %873
  store i16 %875, ptr %876, align 1, !alias.scope !3114
  %877 = load i16, ptr %452, align 1, !alias.scope !3117
  %878 = zext i16 %877 to i32
  store i32 %878, ptr %10, align 1, !alias.scope !3120
  %879 = zext i32 %738 to i64
  switch i64 %457, label %920 [
    i64 0, label %921
    i64 1, label %932
    i64 2, label %943
    i64 3, label %953
    i64 4, label %963
    i64 5, label %972
    i64 6, label %880
    i64 7, label %900
  ]

880:                                              ; preds = %__block_stub_0.12.exit
  %881 = and i32 %450, 15
  %882 = trunc nuw nsw i32 %881 to i8
  switch i8 %882, label %982 [
    i8 0, label %.thread193
    i8 1, label %.thread195
  ]

.thread195:                                       ; preds = %880
  %883 = shl i32 %738, 1
  %884 = load i64, ptr %66, align 1, !alias.scope !3123
  %885 = load i32, ptr %68, align 1, !alias.scope !3126
  %886 = trunc i32 %885 to i16
  %887 = getelementptr inbounds nuw i8, ptr %4, i64 %884
  store i16 %886, ptr %887, align 1, !alias.scope !3129
  %888 = load i16, ptr %405, align 1, !alias.scope !3132
  %889 = load i32, ptr %76, align 1, !alias.scope !3135
  %890 = load i16, ptr %452, align 1, !alias.scope !3138
  %891 = zext i16 %890 to i32
  store i32 %891, ptr %10, align 1, !alias.scope !3141
  br label %997

.thread193:                                       ; preds = %880
  %892 = load i64, ptr %66, align 1, !alias.scope !3123
  %893 = load i32, ptr %68, align 1, !alias.scope !3126
  %894 = trunc i32 %893 to i16
  %895 = getelementptr inbounds nuw i8, ptr %4, i64 %892
  store i16 %894, ptr %895, align 1, !alias.scope !3129
  %896 = load i16, ptr %405, align 1, !alias.scope !3132
  %897 = load i32, ptr %76, align 1, !alias.scope !3135
  %898 = load i16, ptr %452, align 1, !alias.scope !3138
  %899 = zext i16 %898 to i32
  store i32 %899, ptr %10, align 1, !alias.scope !3141
  br label %Handler_0x1d90.exit.i26

900:                                              ; preds = %__block_stub_0.12.exit
  %901 = and i32 %450, 15
  %902 = trunc nuw nsw i32 %901 to i8
  switch i8 %902, label %1002 [
    i8 0, label %.thread196
    i8 1, label %.thread198
  ]

.thread196:                                       ; preds = %900
  %903 = load i64, ptr %66, align 1, !alias.scope !3123
  %904 = load i32, ptr %68, align 1, !alias.scope !3126
  %905 = trunc i32 %904 to i16
  %906 = getelementptr inbounds nuw i8, ptr %4, i64 %903
  store i16 %905, ptr %906, align 1, !alias.scope !3129
  %907 = load i16, ptr %405, align 1, !alias.scope !3132
  %908 = load i32, ptr %76, align 1, !alias.scope !3135
  %909 = load i16, ptr %452, align 1, !alias.scope !3138
  %910 = zext i16 %909 to i32
  store i32 %910, ptr %10, align 1, !alias.scope !3141
  br label %Handler_0x1d90.exit.i26

.thread198:                                       ; preds = %900
  %911 = lshr i32 %738, 2
  %912 = load i64, ptr %66, align 1, !alias.scope !3123
  %913 = load i32, ptr %68, align 1, !alias.scope !3126
  %914 = trunc i32 %913 to i16
  %915 = getelementptr inbounds nuw i8, ptr %4, i64 %912
  store i16 %914, ptr %915, align 1, !alias.scope !3129
  %916 = load i16, ptr %405, align 1, !alias.scope !3132
  %917 = load i32, ptr %76, align 1, !alias.scope !3135
  %918 = load i16, ptr %452, align 1, !alias.scope !3138
  %919 = zext i16 %918 to i32
  store i32 %919, ptr %10, align 1, !alias.scope !3141
  br label %Handler_0x1d90.exit.i26

920:                                              ; preds = %__block_stub_0.12.exit
  unreachable

921:                                              ; preds = %__block_stub_0.12.exit
  %922 = load i64, ptr %66, align 1, !alias.scope !3123
  %923 = load i32, ptr %68, align 1, !alias.scope !3126
  %924 = trunc i32 %923 to i16
  %925 = getelementptr inbounds nuw i8, ptr %4, i64 %922
  store i16 %924, ptr %925, align 1, !alias.scope !3129
  %926 = load i16, ptr %405, align 1, !alias.scope !3132
  %927 = load i32, ptr %76, align 1, !alias.scope !3135
  %928 = load i16, ptr %452, align 1, !alias.scope !3138
  %929 = zext i16 %928 to i32
  store i32 %929, ptr %10, align 1, !alias.scope !3141
  %930 = shl i32 %450, 1
  %931 = add i32 %738, %930
  br label %Handler_0x1d90.exit.i26

932:                                              ; preds = %__block_stub_0.12.exit
  %933 = load i64, ptr %66, align 1, !alias.scope !3123
  %934 = load i32, ptr %68, align 1, !alias.scope !3126
  %935 = trunc i32 %934 to i16
  %936 = getelementptr inbounds nuw i8, ptr %4, i64 %933
  store i16 %935, ptr %936, align 1, !alias.scope !3129
  %937 = load i16, ptr %405, align 1, !alias.scope !3132
  %938 = load i32, ptr %76, align 1, !alias.scope !3135
  %939 = load i16, ptr %452, align 1, !alias.scope !3138
  %940 = zext i16 %939 to i32
  store i32 %940, ptr %10, align 1, !alias.scope !3141
  %941 = shl i32 %450, 1
  %942 = sub i32 %738, %941
  br label %Handler_0x1d90.exit.i26

943:                                              ; preds = %__block_stub_0.12.exit
  %944 = and i32 %738, %450
  %945 = load i64, ptr %66, align 1, !alias.scope !3123
  %946 = load i32, ptr %68, align 1, !alias.scope !3126
  %947 = trunc i32 %946 to i16
  %948 = getelementptr inbounds nuw i8, ptr %4, i64 %945
  store i16 %947, ptr %948, align 1, !alias.scope !3129
  %949 = load i16, ptr %405, align 1, !alias.scope !3132
  %950 = load i32, ptr %76, align 1, !alias.scope !3135
  %951 = load i16, ptr %452, align 1, !alias.scope !3138
  %952 = zext i16 %951 to i32
  store i32 %952, ptr %10, align 1, !alias.scope !3141
  br label %Handler_0x1d90.exit.i26

953:                                              ; preds = %__block_stub_0.12.exit
  %954 = or i32 %738, %450
  %955 = load i64, ptr %66, align 1, !alias.scope !3123
  %956 = load i32, ptr %68, align 1, !alias.scope !3126
  %957 = trunc i32 %956 to i16
  %958 = getelementptr inbounds nuw i8, ptr %4, i64 %955
  store i16 %957, ptr %958, align 1, !alias.scope !3129
  %959 = load i16, ptr %405, align 1, !alias.scope !3132
  %960 = load i32, ptr %76, align 1, !alias.scope !3135
  %961 = load i16, ptr %452, align 1, !alias.scope !3138
  %962 = zext i16 %961 to i32
  store i32 %962, ptr %10, align 1, !alias.scope !3141
  br label %Handler_0x1d90.exit.i26

963:                                              ; preds = %__block_stub_0.12.exit
  %964 = load i64, ptr %66, align 1, !alias.scope !3123
  %965 = load i32, ptr %68, align 1, !alias.scope !3126
  %966 = trunc i32 %965 to i16
  %967 = getelementptr inbounds nuw i8, ptr %4, i64 %964
  store i16 %966, ptr %967, align 1, !alias.scope !3129
  %968 = load i16, ptr %405, align 1, !alias.scope !3132
  %969 = load i32, ptr %76, align 1, !alias.scope !3135
  %970 = load i16, ptr %452, align 1, !alias.scope !3138
  %971 = zext i16 %970 to i32
  store i32 %971, ptr %10, align 1, !alias.scope !3141
  br label %Handler_0x1d90.exit.i26

972:                                              ; preds = %__block_stub_0.12.exit
  %973 = and i32 %738, 65535
  %974 = load i64, ptr %66, align 1, !alias.scope !3123
  %975 = load i32, ptr %68, align 1, !alias.scope !3126
  %976 = trunc i32 %975 to i16
  %977 = getelementptr inbounds nuw i8, ptr %4, i64 %974
  store i16 %976, ptr %977, align 1, !alias.scope !3129
  %978 = load i16, ptr %405, align 1, !alias.scope !3132
  %979 = load i32, ptr %76, align 1, !alias.scope !3135
  %980 = load i16, ptr %452, align 1, !alias.scope !3138
  %981 = zext i16 %980 to i32
  store i32 %981, ptr %10, align 1, !alias.scope !3141
  br label %Handler_0x1d90.exit.i26

982:                                              ; preds = %880
  %983 = add nsw i32 %881, -1
  %984 = zext nneg i32 %983 to i64
  %985 = shl nuw nsw i64 %879, %984
  %986 = shl nuw i64 %985, 1
  %987 = load i64, ptr %66, align 1, !alias.scope !3123
  %988 = load i32, ptr %68, align 1, !alias.scope !3126
  %989 = trunc i32 %988 to i16
  %990 = getelementptr inbounds nuw i8, ptr %4, i64 %987
  store i16 %989, ptr %990, align 1, !alias.scope !3129
  %991 = load i16, ptr %405, align 1, !alias.scope !3132
  %992 = load i32, ptr %76, align 1, !alias.scope !3135
  %993 = load i16, ptr %452, align 1, !alias.scope !3138
  %994 = zext i16 %993 to i32
  store i32 %994, ptr %10, align 1, !alias.scope !3141
  %995 = shl i64 %986, %984
  %996 = trunc i64 %995 to i32
  br label %997

997:                                              ; preds = %.thread195, %982
  %998 = phi i32 [ %992, %982 ], [ %889, %.thread195 ]
  %999 = phi i16 [ %991, %982 ], [ %888, %.thread195 ]
  %1000 = phi i32 [ %996, %982 ], [ %883, %.thread195 ]
  %1001 = shl i32 %1000, 1
  br label %Handler_0x1d90.exit.i26

1002:                                             ; preds = %900
  %1003 = add nsw i32 %901, -1
  %1004 = zext nneg i32 %1003 to i64
  %1005 = lshr i64 %879, %1004
  %1006 = lshr i64 %1005, 1
  %1007 = load i64, ptr %66, align 1, !alias.scope !3123
  %1008 = load i32, ptr %68, align 1, !alias.scope !3126
  %1009 = trunc i32 %1008 to i16
  %1010 = getelementptr inbounds nuw i8, ptr %4, i64 %1007
  store i16 %1009, ptr %1010, align 1, !alias.scope !3129
  %1011 = load i16, ptr %405, align 1, !alias.scope !3132
  %1012 = load i32, ptr %76, align 1, !alias.scope !3135
  %1013 = load i16, ptr %452, align 1, !alias.scope !3138
  %1014 = zext i16 %1013 to i32
  store i32 %1014, ptr %10, align 1, !alias.scope !3141
  %1015 = lshr i64 %1006, %1004
  %1016 = lshr i64 %1015, 1
  %1017 = trunc nuw nsw i64 %1016 to i32
  br label %Handler_0x1d90.exit.i26

Handler_0x1d90.exit.i26:                          ; preds = %.thread196, %.thread193, %921, %932, %943, %953, %963, %972, %997, %.thread198, %1002
  %1018 = phi i32 [ %917, %.thread198 ], [ %927, %921 ], [ %938, %932 ], [ %950, %943 ], [ %960, %953 ], [ %969, %963 ], [ %979, %972 ], [ %908, %.thread196 ], [ %998, %997 ], [ %897, %.thread193 ], [ %1012, %1002 ]
  %1019 = phi i16 [ %916, %.thread198 ], [ %926, %921 ], [ %937, %932 ], [ %949, %943 ], [ %959, %953 ], [ %968, %963 ], [ %978, %972 ], [ %907, %.thread196 ], [ %999, %997 ], [ %896, %.thread193 ], [ %1011, %1002 ]
  %1020 = phi i32 [ %911, %.thread198 ], [ %931, %921 ], [ %942, %932 ], [ %944, %943 ], [ %954, %953 ], [ %738, %963 ], [ %973, %972 ], [ %738, %.thread196 ], [ %1001, %997 ], [ %738, %.thread193 ], [ %1017, %1002 ]
  %1021 = zext i16 %1019 to i32
  %1022 = trunc i32 %1018 to i16
  %1023 = load i64, ptr %66, align 1, !alias.scope !3144
  %1024 = load i32, ptr %68, align 1, !alias.scope !3147
  %1025 = trunc i32 %1024 to i16
  %1026 = getelementptr inbounds nuw i8, ptr %4, i64 %1023
  store i16 %1025, ptr %1026, align 1, !alias.scope !3150
  %1027 = load i32, ptr %129, align 1, !alias.scope !3153
  %1028 = and i32 %1027, 255
  %1029 = load i32, ptr %132, align 1, !alias.scope !3156
  %1030 = load i64, ptr %241, align 1, !alias.scope !3159
  %1031 = add i64 %1030, -6368
  %1032 = tail call i64 @llvm.fshl.i64(i64 %1031, i64 %1031, i64 60)
  switch i64 %1032, label %1068 [
    i64 0, label %1033
    i64 1, label %1035
    i64 2, label %1037
    i64 3, label %1039
    i64 4, label %1041
    i64 5, label %1043
    i64 6, label %1046
    i64 7, label %1057
  ]

1033:                                             ; preds = %Handler_0x1d90.exit.i26
  %1034 = add i32 %1029, %444
  br label %__block_stub_0.10.exit

1035:                                             ; preds = %Handler_0x1d90.exit.i26
  %1036 = sub i32 %444, %1029
  br label %__block_stub_0.10.exit

1037:                                             ; preds = %Handler_0x1d90.exit.i26
  %1038 = and i32 %1029, %444
  br label %__block_stub_0.10.exit

1039:                                             ; preds = %Handler_0x1d90.exit.i26
  %1040 = or i32 %1029, %444
  br label %__block_stub_0.10.exit

1041:                                             ; preds = %Handler_0x1d90.exit.i26
  %1042 = xor i32 %1029, %444
  br label %__block_stub_0.10.exit

1043:                                             ; preds = %Handler_0x1d90.exit.i26
  %1044 = and i32 %444, 65535
  %1045 = xor i32 %1044, 65535
  br label %__block_stub_0.10.exit

1046:                                             ; preds = %Handler_0x1d90.exit.i26
  %1047 = and i32 %1029, 15
  %1048 = trunc nuw nsw i32 %1047 to i8
  switch i8 %1048, label %1049 [
    i8 0, label %__block_stub_0.10.exit
    i8 1, label %1054
  ]

1049:                                             ; preds = %1046
  %1050 = add nsw i32 %1047, -1
  %1051 = zext nneg i32 %1050 to i64
  %1052 = shl nuw nsw i64 %602, %1051
  %1053 = trunc i64 %1052 to i32
  br label %1054

1054:                                             ; preds = %1049, %1046
  %1055 = phi i32 [ %1053, %1049 ], [ %444, %1046 ]
  %1056 = shl i32 %1055, 1
  br label %__block_stub_0.10.exit

1057:                                             ; preds = %Handler_0x1d90.exit.i26
  %1058 = and i32 %1029, 15
  %1059 = trunc nuw nsw i32 %1058 to i8
  switch i8 %1059, label %1062 [
    i8 0, label %__block_stub_0.10.exit
    i8 1, label %1060
  ]

1060:                                             ; preds = %1057
  %1061 = lshr i32 %444, 1
  br label %__block_stub_0.10.exit

1062:                                             ; preds = %1057
  %1063 = add nsw i32 %1058, -1
  %1064 = zext nneg i32 %1063 to i64
  %1065 = lshr i64 %602, %1064
  %1066 = lshr i64 %1065, 1
  %1067 = trunc nuw nsw i64 %1066 to i32
  br label %__block_stub_0.10.exit

1068:                                             ; preds = %Handler_0x1d90.exit.i26
  unreachable

__block_stub_0.10.exit:                           ; preds = %1033, %1035, %1037, %1039, %1041, %1043, %1046, %1054, %1057, %1060, %1062
  %1069 = phi i32 [ %1061, %1060 ], [ %1034, %1033 ], [ %1036, %1035 ], [ %1038, %1037 ], [ %1040, %1039 ], [ %1042, %1041 ], [ %1045, %1043 ], [ %444, %1046 ], [ %1056, %1054 ], [ %444, %1057 ], [ %1067, %1062 ]
  %1070 = load i32, ptr %407, align 1
  %1071 = lshr i32 %1070, 15
  %1072 = trunc i32 %1071 to i8
  %1073 = and i8 %1072, 1
  %1074 = lshr i32 %1070, 16
  %1075 = trunc i32 %1074 to i8
  %1076 = and i8 %1075, 1
  store i16 %1022, ptr %406, align 1, !alias.scope !3162
  %1077 = load i16, ptr %452, align 1, !alias.scope !3165
  %1078 = zext i16 %1077 to i32
  store i32 %1078, ptr %10, align 1, !alias.scope !3168
  %1079 = zext i32 %1020 to i64
  switch i64 %457, label %1115 [
    i64 0, label %1080
    i64 1, label %1082
    i64 2, label %1084
    i64 3, label %1086
    i64 4, label %1088
    i64 5, label %1090
    i64 6, label %1093
    i64 7, label %1104
  ]

1080:                                             ; preds = %__block_stub_0.10.exit
  %1081 = add i32 %1020, %450
  br label %Handler_0x1d90.exit.i30

1082:                                             ; preds = %__block_stub_0.10.exit
  %1083 = sub i32 %1020, %450
  br label %Handler_0x1d90.exit.i30

1084:                                             ; preds = %__block_stub_0.10.exit
  %1085 = and i32 %1020, %450
  br label %Handler_0x1d90.exit.i30

1086:                                             ; preds = %__block_stub_0.10.exit
  %1087 = or i32 %1020, %450
  br label %Handler_0x1d90.exit.i30

1088:                                             ; preds = %__block_stub_0.10.exit
  %1089 = xor i32 %1020, %450
  br label %Handler_0x1d90.exit.i30

1090:                                             ; preds = %__block_stub_0.10.exit
  %1091 = and i32 %1020, 65535
  %1092 = xor i32 %1091, 65535
  br label %Handler_0x1d90.exit.i30

1093:                                             ; preds = %__block_stub_0.10.exit
  %1094 = and i32 %450, 15
  %1095 = trunc nuw nsw i32 %1094 to i8
  switch i8 %1095, label %1096 [
    i8 0, label %Handler_0x1d90.exit.i30
    i8 1, label %1101
  ]

1096:                                             ; preds = %1093
  %1097 = add nsw i32 %1094, -1
  %1098 = zext nneg i32 %1097 to i64
  %1099 = shl nuw nsw i64 %1079, %1098
  %1100 = trunc i64 %1099 to i32
  br label %1101

1101:                                             ; preds = %1096, %1093
  %1102 = phi i32 [ %1100, %1096 ], [ %1020, %1093 ]
  %1103 = shl i32 %1102, 1
  br label %Handler_0x1d90.exit.i30

1104:                                             ; preds = %__block_stub_0.10.exit
  %1105 = and i32 %450, 15
  %1106 = trunc nuw nsw i32 %1105 to i8
  switch i8 %1106, label %1109 [
    i8 0, label %Handler_0x1d90.exit.i30
    i8 1, label %1107
  ]

1107:                                             ; preds = %1104
  %1108 = lshr i32 %1020, 1
  br label %Handler_0x1d90.exit.i30

1109:                                             ; preds = %1104
  %1110 = add nsw i32 %1105, -1
  %1111 = zext nneg i32 %1110 to i64
  %1112 = lshr i64 %1079, %1111
  %1113 = lshr i64 %1112, 1
  %1114 = trunc nuw nsw i64 %1113 to i32
  br label %Handler_0x1d90.exit.i30

1115:                                             ; preds = %__block_stub_0.10.exit
  unreachable

Handler_0x1d90.exit.i30:                          ; preds = %1080, %1082, %1084, %1086, %1088, %1090, %1093, %1101, %1104, %1107, %1109
  %1116 = phi i32 [ %1108, %1107 ], [ %1081, %1080 ], [ %1083, %1082 ], [ %1085, %1084 ], [ %1087, %1086 ], [ %1089, %1088 ], [ %1092, %1090 ], [ %1020, %1093 ], [ %1103, %1101 ], [ %1020, %1104 ], [ %1114, %1109 ]
  store i32 %1116, ptr %14, align 1, !alias.scope !3171
  store i32 %447, ptr %58, align 1, !alias.scope !3174
  %1117 = load i64, ptr %66, align 1, !alias.scope !3177
  %1118 = load i32, ptr %68, align 1, !alias.scope !3180
  %1119 = trunc i32 %1118 to i16
  %1120 = getelementptr inbounds nuw i8, ptr %4, i64 %1117
  store i16 %1119, ptr %1120, align 1, !alias.scope !3183
  store i32 0, ptr %72, align 1, !alias.scope !3186
  store i32 %1021, ptr %127, align 1, !alias.scope !3189
  store i32 0, ptr %128, align 1, !alias.scope !3192
  store i32 %744, ptr %409, align 1, !alias.scope !3195
  store i32 %1028, ptr %129, align 1, !alias.scope !3198
  %1121 = zext i32 %1069 to i64
  %1122 = load i64, ptr %410, align 1, !alias.scope !3201
  %1123 = add i64 %1122, -6368
  %1124 = tail call i64 @llvm.fshl.i64(i64 %1123, i64 %1123, i64 60)
  switch i64 %1124, label %1160 [
    i64 0, label %1125
    i64 1, label %1127
    i64 2, label %1129
    i64 3, label %1131
    i64 4, label %1133
    i64 5, label %1135
    i64 6, label %1138
    i64 7, label %1149
  ]

1125:                                             ; preds = %Handler_0x1d90.exit.i30
  %1126 = add i32 %1069, %1029
  br label %__block_stub_0.16.exit

1127:                                             ; preds = %Handler_0x1d90.exit.i30
  %1128 = sub i32 %1069, %1029
  br label %__block_stub_0.16.exit

1129:                                             ; preds = %Handler_0x1d90.exit.i30
  %1130 = and i32 %1069, %1029
  br label %__block_stub_0.16.exit

1131:                                             ; preds = %Handler_0x1d90.exit.i30
  %1132 = or i32 %1069, %1029
  br label %__block_stub_0.16.exit

1133:                                             ; preds = %Handler_0x1d90.exit.i30
  %1134 = xor i32 %1069, %1029
  br label %__block_stub_0.16.exit

1135:                                             ; preds = %Handler_0x1d90.exit.i30
  %1136 = and i32 %1069, 65535
  %1137 = xor i32 %1136, 65535
  br label %__block_stub_0.16.exit

1138:                                             ; preds = %Handler_0x1d90.exit.i30
  %1139 = and i32 %1029, 15
  %1140 = trunc nuw nsw i32 %1139 to i8
  switch i8 %1140, label %1141 [
    i8 0, label %__block_stub_0.16.exit
    i8 1, label %1146
  ]

1141:                                             ; preds = %1138
  %1142 = add nsw i32 %1139, -1
  %1143 = zext nneg i32 %1142 to i64
  %1144 = shl nuw nsw i64 %1121, %1143
  %1145 = trunc i64 %1144 to i32
  br label %1146

1146:                                             ; preds = %1141, %1138
  %1147 = phi i32 [ %1145, %1141 ], [ %1069, %1138 ]
  %1148 = shl i32 %1147, 1
  br label %__block_stub_0.16.exit

1149:                                             ; preds = %Handler_0x1d90.exit.i30
  %1150 = and i32 %1029, 15
  %1151 = trunc nuw nsw i32 %1150 to i8
  switch i8 %1151, label %1154 [
    i8 0, label %__block_stub_0.16.exit
    i8 1, label %1152
  ]

1152:                                             ; preds = %1149
  %1153 = lshr i32 %1069, 1
  br label %__block_stub_0.16.exit

1154:                                             ; preds = %1149
  %1155 = add nsw i32 %1150, -1
  %1156 = zext nneg i32 %1155 to i64
  %1157 = lshr i64 %1121, %1156
  %1158 = lshr i64 %1157, 1
  %1159 = trunc nuw nsw i64 %1158 to i32
  br label %__block_stub_0.16.exit

1160:                                             ; preds = %Handler_0x1d90.exit.i30
  unreachable

__block_stub_0.16.exit:                           ; preds = %1125, %1127, %1129, %1131, %1133, %1135, %1138, %1146, %1149, %1152, %1154
  %1161 = phi i32 [ %1153, %1152 ], [ %1126, %1125 ], [ %1128, %1127 ], [ %1130, %1129 ], [ %1132, %1131 ], [ %1134, %1133 ], [ %1137, %1135 ], [ %1069, %1138 ], [ %1148, %1146 ], [ %1069, %1149 ], [ %1159, %1154 ]
  store i32 %1161, ptr %134, align 1, !alias.scope !3204
  %1162 = and i32 %1070, 65535
  %1163 = icmp eq i32 %1162, 0
  %1164 = zext i1 %1163 to i8
  store i8 %1164, ptr %333, align 1, !alias.scope !3207
  store i8 %1073, ptr %338, align 1, !alias.scope !3210
  store i8 %1076, ptr %408, align 1, !alias.scope !3213
  store i32 %443, ptr %73, align 1, !alias.scope !3216
  store i16 %1022, ptr %342, align 1, !alias.scope !3219
  store i16 12, ptr %0, align 2, !alias.scope !2745
  store i16 8, ptr %1, align 2, !alias.scope !2745
  store i16 7, ptr %2, align 2, !alias.scope !2745
  store i16 2, ptr %3, align 2, !alias.scope !2745
  store i16 90, ptr %4, align 2, !alias.scope !2745
  %1165 = load i64, ptr %5, align 1, !alias.scope !3222
  %1166 = getelementptr inbounds nuw i8, ptr %4, i64 %1165
  %1167 = load i16, ptr %1166, align 1, !alias.scope !3225
  %1168 = zext i16 %1167 to i32
  store i32 %1168, ptr %10, align 1, !alias.scope !3228
  store i32 2, ptr %11, align 1, !alias.scope !3231
  %1169 = load i32, ptr %12, align 1, !alias.scope !3234
  %1170 = zext i32 %1116 to i64
  %1171 = load i64, ptr %17, align 1, !alias.scope !3237
  %1172 = add i64 %1171, -6368
  %1173 = tail call i64 @llvm.fshl.i64(i64 %1172, i64 %1172, i64 60)
  switch i64 %1173, label %1209 [
    i64 0, label %1174
    i64 1, label %1176
    i64 2, label %1178
    i64 3, label %1180
    i64 4, label %1182
    i64 5, label %1184
    i64 6, label %1187
    i64 7, label %1198
  ]

1174:                                             ; preds = %__block_stub_0.16.exit
  %1175 = add i32 %1169, %1116
  br label %Handler_0x1a30.exit.i33

1176:                                             ; preds = %__block_stub_0.16.exit
  %1177 = sub i32 %1116, %1169
  br label %Handler_0x1a30.exit.i33

1178:                                             ; preds = %__block_stub_0.16.exit
  %1179 = and i32 %1169, %1116
  br label %Handler_0x1a30.exit.i33

1180:                                             ; preds = %__block_stub_0.16.exit
  %1181 = or i32 %1169, %1116
  br label %Handler_0x1a30.exit.i33

1182:                                             ; preds = %__block_stub_0.16.exit
  %1183 = xor i32 %1169, %1116
  br label %Handler_0x1a30.exit.i33

1184:                                             ; preds = %__block_stub_0.16.exit
  %1185 = and i32 %1116, 65535
  %1186 = xor i32 %1185, 65535
  br label %Handler_0x1a30.exit.i33

1187:                                             ; preds = %__block_stub_0.16.exit
  %1188 = and i32 %1169, 15
  %1189 = trunc nuw nsw i32 %1188 to i8
  switch i8 %1189, label %1190 [
    i8 0, label %Handler_0x1a30.exit.i33
    i8 1, label %1195
  ]

1190:                                             ; preds = %1187
  %1191 = add nsw i32 %1188, -1
  %1192 = zext nneg i32 %1191 to i64
  %1193 = shl nuw nsw i64 %1170, %1192
  %1194 = trunc i64 %1193 to i32
  br label %1195

1195:                                             ; preds = %1190, %1187
  %1196 = phi i32 [ %1194, %1190 ], [ %1116, %1187 ]
  %1197 = shl i32 %1196, 1
  br label %Handler_0x1a30.exit.i33

1198:                                             ; preds = %__block_stub_0.16.exit
  %1199 = and i32 %1169, 15
  %1200 = trunc nuw nsw i32 %1199 to i8
  switch i8 %1200, label %1203 [
    i8 0, label %Handler_0x1a30.exit.i33
    i8 1, label %1201
  ]

1201:                                             ; preds = %1198
  %1202 = lshr i32 %1116, 1
  br label %Handler_0x1a30.exit.i33

1203:                                             ; preds = %1198
  %1204 = add nsw i32 %1199, -1
  %1205 = zext nneg i32 %1204 to i64
  %1206 = lshr i64 %1170, %1205
  %1207 = lshr i64 %1206, 1
  %1208 = trunc nuw nsw i64 %1207 to i32
  br label %Handler_0x1a30.exit.i33

1209:                                             ; preds = %__block_stub_0.16.exit
  unreachable

Handler_0x1a30.exit.i33:                          ; preds = %1203, %1201, %1198, %1195, %1187, %1184, %1182, %1180, %1178, %1176, %1174
  %1210 = phi i32 [ %1202, %1201 ], [ %1175, %1174 ], [ %1177, %1176 ], [ %1179, %1178 ], [ %1181, %1180 ], [ %1183, %1182 ], [ %1186, %1184 ], [ %1116, %1187 ], [ %1197, %1195 ], [ %1116, %1198 ], [ %1208, %1203 ]
  store i32 %1210, ptr %14, align 1, !alias.scope !3240
  store i32 %447, ptr %58, align 1, !alias.scope !3243
  %1211 = load i32, ptr %61, align 1, !alias.scope !3246
  %1212 = load i32, ptr %63, align 1, !alias.scope !3249
  %1213 = icmp ugt i32 %1211, %1212
  br i1 %1213, label %inst_0x1dba.i.i35, label %__block_stub_0.14.exit

inst_0x1dba.i.i35:                                ; preds = %Handler_0x1a30.exit.i33
  tail call void @exit(i32 1) #15, !noalias !3252
  unreachable

__block_stub_0.14.exit:                           ; preds = %Handler_0x1a30.exit.i33
  %1214 = load i64, ptr %66, align 1, !alias.scope !3255
  %1215 = load i32, ptr %68, align 1, !alias.scope !3258
  %1216 = trunc i32 %1215 to i16
  %1217 = getelementptr inbounds nuw i8, ptr %4, i64 %1214
  store i16 %1216, ptr %1217, align 1, !alias.scope !3261
  %1218 = load i16, ptr %1166, align 1, !alias.scope !3264
  %1219 = zext i16 %1218 to i32
  store i32 %1219, ptr %10, align 1, !alias.scope !3267
  store i32 3, ptr %11, align 1, !alias.scope !3270
  %1220 = zext i32 %1210 to i64
  switch i64 %1173, label %1256 [
    i64 0, label %1221
    i64 1, label %1223
    i64 2, label %1225
    i64 3, label %1227
    i64 4, label %1229
    i64 5, label %1231
    i64 6, label %1234
    i64 7, label %1245
  ]

1221:                                             ; preds = %__block_stub_0.14.exit
  %1222 = add i32 %1210, %1169
  br label %Handler_0x1d90.exit.i37

1223:                                             ; preds = %__block_stub_0.14.exit
  %1224 = sub i32 %1210, %1169
  br label %Handler_0x1d90.exit.i37

1225:                                             ; preds = %__block_stub_0.14.exit
  %1226 = and i32 %1210, %1169
  br label %Handler_0x1d90.exit.i37

1227:                                             ; preds = %__block_stub_0.14.exit
  %1228 = or i32 %1210, %1169
  br label %Handler_0x1d90.exit.i37

1229:                                             ; preds = %__block_stub_0.14.exit
  %1230 = xor i32 %1210, %1169
  br label %Handler_0x1d90.exit.i37

1231:                                             ; preds = %__block_stub_0.14.exit
  %1232 = and i32 %1210, 65535
  %1233 = xor i32 %1232, 65535
  br label %Handler_0x1d90.exit.i37

1234:                                             ; preds = %__block_stub_0.14.exit
  %1235 = and i32 %1169, 15
  %1236 = trunc nuw nsw i32 %1235 to i8
  switch i8 %1236, label %1237 [
    i8 0, label %Handler_0x1d90.exit.i37
    i8 1, label %1242
  ]

1237:                                             ; preds = %1234
  %1238 = add nsw i32 %1235, -1
  %1239 = zext nneg i32 %1238 to i64
  %1240 = shl nuw nsw i64 %1220, %1239
  %1241 = trunc i64 %1240 to i32
  br label %1242

1242:                                             ; preds = %1237, %1234
  %1243 = phi i32 [ %1241, %1237 ], [ %1210, %1234 ]
  %1244 = shl i32 %1243, 1
  br label %Handler_0x1d90.exit.i37

1245:                                             ; preds = %__block_stub_0.14.exit
  %1246 = and i32 %1169, 15
  %1247 = trunc nuw nsw i32 %1246 to i8
  switch i8 %1247, label %1250 [
    i8 0, label %Handler_0x1d90.exit.i37
    i8 1, label %1248
  ]

1248:                                             ; preds = %1245
  %1249 = lshr i32 %1210, 1
  br label %Handler_0x1d90.exit.i37

1250:                                             ; preds = %1245
  %1251 = add nsw i32 %1246, -1
  %1252 = zext nneg i32 %1251 to i64
  %1253 = lshr i64 %1220, %1252
  %1254 = lshr i64 %1253, 1
  %1255 = trunc nuw nsw i64 %1254 to i32
  br label %Handler_0x1d90.exit.i37

1256:                                             ; preds = %__block_stub_0.14.exit
  unreachable

Handler_0x1d90.exit.i37:                          ; preds = %1221, %1223, %1225, %1227, %1229, %1231, %1234, %1242, %1245, %1248, %1250
  %1257 = phi i32 [ %1249, %1248 ], [ %1222, %1221 ], [ %1224, %1223 ], [ %1226, %1225 ], [ %1228, %1227 ], [ %1230, %1229 ], [ %1233, %1231 ], [ %1210, %1234 ], [ %1244, %1242 ], [ %1210, %1245 ], [ %1255, %1250 ]
  %1258 = load i64, ptr %66, align 1, !alias.scope !3273
  %1259 = load i32, ptr %68, align 1, !alias.scope !3276
  %1260 = trunc i32 %1259 to i16
  %1261 = getelementptr inbounds nuw i8, ptr %4, i64 %1258
  store i16 %1260, ptr %1261, align 1, !alias.scope !3279
  store i32 %744, ptr %127, align 1, !alias.scope !3282
  %1262 = zext i32 %1161 to i64
  switch i64 %605, label %1298 [
    i64 0, label %1263
    i64 1, label %1265
    i64 2, label %1267
    i64 3, label %1269
    i64 4, label %1271
    i64 5, label %1273
    i64 6, label %1276
    i64 7, label %1287
  ]

1263:                                             ; preds = %Handler_0x1d90.exit.i37
  %1264 = add i32 %1161, %1029
  br label %__block_stub_0.23.exit

1265:                                             ; preds = %Handler_0x1d90.exit.i37
  %1266 = sub i32 %1161, %1029
  br label %__block_stub_0.23.exit

1267:                                             ; preds = %Handler_0x1d90.exit.i37
  %1268 = and i32 %1161, %1029
  br label %__block_stub_0.23.exit

1269:                                             ; preds = %Handler_0x1d90.exit.i37
  %1270 = or i32 %1161, %1029
  br label %__block_stub_0.23.exit

1271:                                             ; preds = %Handler_0x1d90.exit.i37
  %1272 = xor i32 %1161, %1029
  br label %__block_stub_0.23.exit

1273:                                             ; preds = %Handler_0x1d90.exit.i37
  %1274 = and i32 %1161, 65535
  %1275 = xor i32 %1274, 65535
  br label %__block_stub_0.23.exit

1276:                                             ; preds = %Handler_0x1d90.exit.i37
  %1277 = and i32 %1029, 15
  %1278 = trunc nuw nsw i32 %1277 to i8
  switch i8 %1278, label %1279 [
    i8 0, label %__block_stub_0.23.exit
    i8 1, label %1284
  ]

1279:                                             ; preds = %1276
  %1280 = add nsw i32 %1277, -1
  %1281 = zext nneg i32 %1280 to i64
  %1282 = shl nuw nsw i64 %1262, %1281
  %1283 = trunc i64 %1282 to i32
  br label %1284

1284:                                             ; preds = %1279, %1276
  %1285 = phi i32 [ %1283, %1279 ], [ %1161, %1276 ]
  %1286 = shl i32 %1285, 1
  br label %__block_stub_0.23.exit

1287:                                             ; preds = %Handler_0x1d90.exit.i37
  %1288 = and i32 %1029, 15
  %1289 = trunc nuw nsw i32 %1288 to i8
  switch i8 %1289, label %1292 [
    i8 0, label %__block_stub_0.23.exit
    i8 1, label %1290
  ]

1290:                                             ; preds = %1287
  %1291 = lshr i32 %1161, 1
  br label %__block_stub_0.23.exit

1292:                                             ; preds = %1287
  %1293 = add nsw i32 %1288, -1
  %1294 = zext nneg i32 %1293 to i64
  %1295 = lshr i64 %1262, %1294
  %1296 = lshr i64 %1295, 1
  %1297 = trunc nuw nsw i64 %1296 to i32
  br label %__block_stub_0.23.exit

1298:                                             ; preds = %Handler_0x1d90.exit.i37
  unreachable

__block_stub_0.23.exit:                           ; preds = %1263, %1265, %1267, %1269, %1271, %1273, %1276, %1284, %1287, %1290, %1292
  %1299 = phi i32 [ %1291, %1290 ], [ %1264, %1263 ], [ %1266, %1265 ], [ %1268, %1267 ], [ %1270, %1269 ], [ %1272, %1271 ], [ %1275, %1273 ], [ %1161, %1276 ], [ %1286, %1284 ], [ %1161, %1287 ], [ %1297, %1292 ]
  store i32 %443, ptr %73, align 1, !alias.scope !3285
  store i16 %1022, ptr %406, align 1, !alias.scope !3288
  %1300 = load i16, ptr %1166, align 1, !alias.scope !3291
  %1301 = zext i16 %1300 to i32
  store i32 %1301, ptr %10, align 1, !alias.scope !3294
  %1302 = zext i32 %1257 to i64
  switch i64 %1173, label %1338 [
    i64 0, label %1303
    i64 1, label %1305
    i64 2, label %1307
    i64 3, label %1309
    i64 4, label %1311
    i64 5, label %1313
    i64 6, label %1316
    i64 7, label %1327
  ]

1303:                                             ; preds = %__block_stub_0.23.exit
  %1304 = add i32 %1257, %1169
  br label %Handler_0x1d90.exit.i41

1305:                                             ; preds = %__block_stub_0.23.exit
  %1306 = sub i32 %1257, %1169
  br label %Handler_0x1d90.exit.i41

1307:                                             ; preds = %__block_stub_0.23.exit
  %1308 = and i32 %1257, %1169
  br label %Handler_0x1d90.exit.i41

1309:                                             ; preds = %__block_stub_0.23.exit
  %1310 = or i32 %1257, %1169
  br label %Handler_0x1d90.exit.i41

1311:                                             ; preds = %__block_stub_0.23.exit
  %1312 = xor i32 %1257, %1169
  br label %Handler_0x1d90.exit.i41

1313:                                             ; preds = %__block_stub_0.23.exit
  %1314 = and i32 %1257, 65535
  %1315 = xor i32 %1314, 65535
  br label %Handler_0x1d90.exit.i41

1316:                                             ; preds = %__block_stub_0.23.exit
  %1317 = and i32 %1169, 15
  %1318 = trunc nuw nsw i32 %1317 to i8
  switch i8 %1318, label %1319 [
    i8 0, label %Handler_0x1d90.exit.i41
    i8 1, label %1324
  ]

1319:                                             ; preds = %1316
  %1320 = add nsw i32 %1317, -1
  %1321 = zext nneg i32 %1320 to i64
  %1322 = shl nuw nsw i64 %1302, %1321
  %1323 = trunc i64 %1322 to i32
  br label %1324

1324:                                             ; preds = %1319, %1316
  %1325 = phi i32 [ %1323, %1319 ], [ %1257, %1316 ]
  %1326 = shl i32 %1325, 1
  br label %Handler_0x1d90.exit.i41

1327:                                             ; preds = %__block_stub_0.23.exit
  %1328 = and i32 %1169, 15
  %1329 = trunc nuw nsw i32 %1328 to i8
  switch i8 %1329, label %1332 [
    i8 0, label %Handler_0x1d90.exit.i41
    i8 1, label %1330
  ]

1330:                                             ; preds = %1327
  %1331 = lshr i32 %1257, 1
  br label %Handler_0x1d90.exit.i41

1332:                                             ; preds = %1327
  %1333 = add nsw i32 %1328, -1
  %1334 = zext nneg i32 %1333 to i64
  %1335 = lshr i64 %1302, %1334
  %1336 = lshr i64 %1335, 1
  %1337 = trunc nuw nsw i64 %1336 to i32
  br label %Handler_0x1d90.exit.i41

1338:                                             ; preds = %__block_stub_0.23.exit
  unreachable

Handler_0x1d90.exit.i41:                          ; preds = %1303, %1305, %1307, %1309, %1311, %1313, %1316, %1324, %1327, %1330, %1332
  %1339 = phi i32 [ %1331, %1330 ], [ %1304, %1303 ], [ %1306, %1305 ], [ %1308, %1307 ], [ %1310, %1309 ], [ %1312, %1311 ], [ %1315, %1313 ], [ %1257, %1316 ], [ %1326, %1324 ], [ %1257, %1327 ], [ %1337, %1332 ]
  %1340 = load i64, ptr %66, align 1, !alias.scope !3297
  %1341 = load i32, ptr %68, align 1, !alias.scope !3300
  %1342 = trunc i32 %1341 to i16
  %1343 = getelementptr inbounds nuw i8, ptr %4, i64 %1340
  store i16 %1342, ptr %1343, align 1, !alias.scope !3303
  store i32 0, ptr %72, align 1, !alias.scope !3306
  store i32 0, ptr %128, align 1, !alias.scope !3309
  store i32 %744, ptr %409, align 1, !alias.scope !3312
  store i32 %1028, ptr %129, align 1, !alias.scope !3315
  %1344 = zext i32 %1299 to i64
  switch i64 %1124, label %1380 [
    i64 0, label %1345
    i64 1, label %1347
    i64 2, label %1349
    i64 3, label %1351
    i64 4, label %1353
    i64 5, label %1355
    i64 6, label %1358
    i64 7, label %1369
  ]

1345:                                             ; preds = %Handler_0x1d90.exit.i41
  %1346 = add i32 %1299, %1029
  br label %__block_stub_0.8.exit

1347:                                             ; preds = %Handler_0x1d90.exit.i41
  %1348 = sub i32 %1299, %1029
  br label %__block_stub_0.8.exit

1349:                                             ; preds = %Handler_0x1d90.exit.i41
  %1350 = and i32 %1299, %1029
  br label %__block_stub_0.8.exit

1351:                                             ; preds = %Handler_0x1d90.exit.i41
  %1352 = or i32 %1299, %1029
  br label %__block_stub_0.8.exit

1353:                                             ; preds = %Handler_0x1d90.exit.i41
  %1354 = xor i32 %1299, %1029
  br label %__block_stub_0.8.exit

1355:                                             ; preds = %Handler_0x1d90.exit.i41
  %1356 = and i32 %1299, 65535
  %1357 = xor i32 %1356, 65535
  br label %__block_stub_0.8.exit

1358:                                             ; preds = %Handler_0x1d90.exit.i41
  %1359 = and i32 %1029, 15
  %1360 = trunc nuw nsw i32 %1359 to i8
  switch i8 %1360, label %1361 [
    i8 0, label %__block_stub_0.8.exit
    i8 1, label %1366
  ]

1361:                                             ; preds = %1358
  %1362 = add nsw i32 %1359, -1
  %1363 = zext nneg i32 %1362 to i64
  %1364 = shl nuw nsw i64 %1344, %1363
  %1365 = trunc i64 %1364 to i32
  br label %1366

1366:                                             ; preds = %1361, %1358
  %1367 = phi i32 [ %1365, %1361 ], [ %1299, %1358 ]
  %1368 = shl i32 %1367, 1
  br label %__block_stub_0.8.exit

1369:                                             ; preds = %Handler_0x1d90.exit.i41
  %1370 = and i32 %1029, 15
  %1371 = trunc nuw nsw i32 %1370 to i8
  switch i8 %1371, label %1374 [
    i8 0, label %__block_stub_0.8.exit
    i8 1, label %1372
  ]

1372:                                             ; preds = %1369
  %1373 = lshr i32 %1299, 1
  br label %__block_stub_0.8.exit

1374:                                             ; preds = %1369
  %1375 = add nsw i32 %1370, -1
  %1376 = zext nneg i32 %1375 to i64
  %1377 = lshr i64 %1344, %1376
  %1378 = lshr i64 %1377, 1
  %1379 = trunc nuw nsw i64 %1378 to i32
  br label %__block_stub_0.8.exit

1380:                                             ; preds = %Handler_0x1d90.exit.i41
  unreachable

__block_stub_0.8.exit:                            ; preds = %1345, %1347, %1349, %1351, %1353, %1355, %1358, %1366, %1369, %1372, %1374
  %1381 = phi i32 [ %1373, %1372 ], [ %1346, %1345 ], [ %1348, %1347 ], [ %1350, %1349 ], [ %1352, %1351 ], [ %1354, %1353 ], [ %1357, %1355 ], [ %1299, %1358 ], [ %1368, %1366 ], [ %1299, %1369 ], [ %1379, %1374 ]
  store i32 %1381, ptr %134, align 1, !alias.scope !3318
  store i8 %1164, ptr %333, align 1, !alias.scope !3321
  store i8 %1073, ptr %338, align 1, !alias.scope !3324
  store i8 %1076, ptr %408, align 1, !alias.scope !3327
  store i16 %1022, ptr %342, align 1, !alias.scope !3330
  %1382 = load i16, ptr %1166, align 1, !alias.scope !3333
  %1383 = zext i16 %1382 to i32
  store i32 %1383, ptr %10, align 1, !alias.scope !3336
  %1384 = zext i32 %1339 to i64
  switch i64 %1173, label %1420 [
    i64 0, label %1385
    i64 1, label %1387
    i64 2, label %1389
    i64 3, label %1391
    i64 4, label %1393
    i64 5, label %1395
    i64 6, label %1398
    i64 7, label %1409
  ]

1385:                                             ; preds = %__block_stub_0.8.exit
  %1386 = add i32 %1339, %1169
  br label %__block_stub_0.7.exit

1387:                                             ; preds = %__block_stub_0.8.exit
  %1388 = sub i32 %1339, %1169
  br label %__block_stub_0.7.exit

1389:                                             ; preds = %__block_stub_0.8.exit
  %1390 = and i32 %1339, %1169
  br label %__block_stub_0.7.exit

1391:                                             ; preds = %__block_stub_0.8.exit
  %1392 = or i32 %1339, %1169
  br label %__block_stub_0.7.exit

1393:                                             ; preds = %__block_stub_0.8.exit
  %1394 = xor i32 %1339, %1169
  br label %__block_stub_0.7.exit

1395:                                             ; preds = %__block_stub_0.8.exit
  %1396 = and i32 %1339, 65535
  %1397 = xor i32 %1396, 65535
  br label %__block_stub_0.7.exit

1398:                                             ; preds = %__block_stub_0.8.exit
  %1399 = and i32 %1169, 15
  %1400 = trunc nuw nsw i32 %1399 to i8
  switch i8 %1400, label %1401 [
    i8 0, label %__block_stub_0.7.exit
    i8 1, label %1406
  ]

1401:                                             ; preds = %1398
  %1402 = add nsw i32 %1399, -1
  %1403 = zext nneg i32 %1402 to i64
  %1404 = shl nuw nsw i64 %1384, %1403
  %1405 = trunc i64 %1404 to i32
  br label %1406

1406:                                             ; preds = %1401, %1398
  %1407 = phi i32 [ %1405, %1401 ], [ %1339, %1398 ]
  %1408 = shl i32 %1407, 1
  br label %__block_stub_0.7.exit

1409:                                             ; preds = %__block_stub_0.8.exit
  %1410 = and i32 %1169, 15
  %1411 = trunc nuw nsw i32 %1410 to i8
  switch i8 %1411, label %1414 [
    i8 0, label %__block_stub_0.7.exit
    i8 1, label %1412
  ]

1412:                                             ; preds = %1409
  %1413 = lshr i32 %1339, 1
  br label %__block_stub_0.7.exit

1414:                                             ; preds = %1409
  %1415 = add nsw i32 %1410, -1
  %1416 = zext nneg i32 %1415 to i64
  %1417 = lshr i64 %1384, %1416
  %1418 = lshr i64 %1417, 1
  %1419 = trunc nuw nsw i64 %1418 to i32
  br label %__block_stub_0.7.exit

1420:                                             ; preds = %__block_stub_0.8.exit
  unreachable

__block_stub_0.7.exit:                            ; preds = %1385, %1387, %1389, %1391, %1393, %1395, %1398, %1406, %1409, %1412, %1414
  %1421 = phi i32 [ %1413, %1412 ], [ %1386, %1385 ], [ %1388, %1387 ], [ %1390, %1389 ], [ %1392, %1391 ], [ %1394, %1393 ], [ %1397, %1395 ], [ %1339, %1398 ], [ %1408, %1406 ], [ %1339, %1409 ], [ %1419, %1414 ]
  store i32 %1421, ptr %14, align 1, !alias.scope !3339
  store i32 %447, ptr %58, align 1, !alias.scope !3342
  %1422 = load i64, ptr %66, align 1, !alias.scope !3345
  %1423 = load i32, ptr %68, align 1, !alias.scope !3348
  %1424 = trunc i32 %1423 to i16
  %1425 = getelementptr inbounds nuw i8, ptr %4, i64 %1422
  store i16 %1424, ptr %1425, align 1, !alias.scope !3351
  store i16 12, ptr %0, align 2, !alias.scope !2745
  store i16 8, ptr %1, align 2, !alias.scope !2745
  store i16 8, ptr %2, align 2, !alias.scope !2745
  store i16 3, ptr %3, align 2, !alias.scope !2745
  store i16 99, ptr %4, align 2, !alias.scope !2745
  %1426 = load i16, ptr %1166, align 1, !alias.scope !3354
  %1427 = zext i16 %1426 to i32
  store i32 %1427, ptr %10, align 1, !alias.scope !3357
  %1428 = zext i32 %1421 to i64
  switch i64 %1173, label %1464 [
    i64 0, label %1429
    i64 1, label %1431
    i64 2, label %1433
    i64 3, label %1435
    i64 4, label %1437
    i64 5, label %1439
    i64 6, label %1442
    i64 7, label %1453
  ]

1429:                                             ; preds = %__block_stub_0.7.exit
  %1430 = add i32 %1421, %1169
  br label %Handler_0x1d90.exit.i48

1431:                                             ; preds = %__block_stub_0.7.exit
  %1432 = sub i32 %1421, %1169
  br label %Handler_0x1d90.exit.i48

1433:                                             ; preds = %__block_stub_0.7.exit
  %1434 = and i32 %1421, %1169
  br label %Handler_0x1d90.exit.i48

1435:                                             ; preds = %__block_stub_0.7.exit
  %1436 = or i32 %1421, %1169
  br label %Handler_0x1d90.exit.i48

1437:                                             ; preds = %__block_stub_0.7.exit
  %1438 = xor i32 %1421, %1169
  br label %Handler_0x1d90.exit.i48

1439:                                             ; preds = %__block_stub_0.7.exit
  %1440 = and i32 %1421, 65535
  %1441 = xor i32 %1440, 65535
  br label %Handler_0x1d90.exit.i48

1442:                                             ; preds = %__block_stub_0.7.exit
  %1443 = and i32 %1169, 15
  %1444 = trunc nuw nsw i32 %1443 to i8
  switch i8 %1444, label %1445 [
    i8 0, label %Handler_0x1d90.exit.i48
    i8 1, label %1450
  ]

1445:                                             ; preds = %1442
  %1446 = add nsw i32 %1443, -1
  %1447 = zext nneg i32 %1446 to i64
  %1448 = shl nuw nsw i64 %1428, %1447
  %1449 = trunc i64 %1448 to i32
  br label %1450

1450:                                             ; preds = %1445, %1442
  %1451 = phi i32 [ %1449, %1445 ], [ %1421, %1442 ]
  %1452 = shl i32 %1451, 1
  br label %Handler_0x1d90.exit.i48

1453:                                             ; preds = %__block_stub_0.7.exit
  %1454 = and i32 %1169, 15
  %1455 = trunc nuw nsw i32 %1454 to i8
  switch i8 %1455, label %1458 [
    i8 0, label %Handler_0x1d90.exit.i48
    i8 1, label %1456
  ]

1456:                                             ; preds = %1453
  %1457 = lshr i32 %1421, 1
  br label %Handler_0x1d90.exit.i48

1458:                                             ; preds = %1453
  %1459 = add nsw i32 %1454, -1
  %1460 = zext nneg i32 %1459 to i64
  %1461 = lshr i64 %1428, %1460
  %1462 = lshr i64 %1461, 1
  %1463 = trunc nuw nsw i64 %1462 to i32
  br label %Handler_0x1d90.exit.i48

1464:                                             ; preds = %__block_stub_0.7.exit
  unreachable

Handler_0x1d90.exit.i48:                          ; preds = %1429, %1431, %1433, %1435, %1437, %1439, %1442, %1450, %1453, %1456, %1458
  %1465 = phi i32 [ %1457, %1456 ], [ %1430, %1429 ], [ %1432, %1431 ], [ %1434, %1433 ], [ %1436, %1435 ], [ %1438, %1437 ], [ %1441, %1439 ], [ %1421, %1442 ], [ %1452, %1450 ], [ %1421, %1453 ], [ %1463, %1458 ]
  %1466 = load i64, ptr %66, align 1, !alias.scope !3360
  %1467 = load i32, ptr %68, align 1, !alias.scope !3363
  %1468 = trunc i32 %1467 to i16
  %1469 = getelementptr inbounds nuw i8, ptr %4, i64 %1466
  store i16 %1468, ptr %1469, align 1, !alias.scope !3366
  %1470 = zext i32 %1381 to i64
  switch i64 %1032, label %1506 [
    i64 0, label %1471
    i64 1, label %1473
    i64 2, label %1475
    i64 3, label %1477
    i64 4, label %1479
    i64 5, label %1481
    i64 6, label %1484
    i64 7, label %1495
  ]

1471:                                             ; preds = %Handler_0x1d90.exit.i48
  %1472 = add i32 %1381, %1029
  br label %__block_stub_0.6.exit

1473:                                             ; preds = %Handler_0x1d90.exit.i48
  %1474 = sub i32 %1381, %1029
  br label %__block_stub_0.6.exit

1475:                                             ; preds = %Handler_0x1d90.exit.i48
  %1476 = and i32 %1381, %1029
  br label %__block_stub_0.6.exit

1477:                                             ; preds = %Handler_0x1d90.exit.i48
  %1478 = or i32 %1381, %1029
  br label %__block_stub_0.6.exit

1479:                                             ; preds = %Handler_0x1d90.exit.i48
  %1480 = xor i32 %1381, %1029
  br label %__block_stub_0.6.exit

1481:                                             ; preds = %Handler_0x1d90.exit.i48
  %1482 = and i32 %1381, 65535
  %1483 = xor i32 %1482, 65535
  br label %__block_stub_0.6.exit

1484:                                             ; preds = %Handler_0x1d90.exit.i48
  %1485 = and i32 %1029, 15
  %1486 = trunc nuw nsw i32 %1485 to i8
  switch i8 %1486, label %1487 [
    i8 0, label %__block_stub_0.6.exit
    i8 1, label %1492
  ]

1487:                                             ; preds = %1484
  %1488 = add nsw i32 %1485, -1
  %1489 = zext nneg i32 %1488 to i64
  %1490 = shl nuw nsw i64 %1470, %1489
  %1491 = trunc i64 %1490 to i32
  br label %1492

1492:                                             ; preds = %1487, %1484
  %1493 = phi i32 [ %1491, %1487 ], [ %1381, %1484 ]
  %1494 = shl i32 %1493, 1
  br label %__block_stub_0.6.exit

1495:                                             ; preds = %Handler_0x1d90.exit.i48
  %1496 = and i32 %1029, 15
  %1497 = trunc nuw nsw i32 %1496 to i8
  switch i8 %1497, label %1500 [
    i8 0, label %__block_stub_0.6.exit
    i8 1, label %1498
  ]

1498:                                             ; preds = %1495
  %1499 = lshr i32 %1381, 1
  br label %__block_stub_0.6.exit

1500:                                             ; preds = %1495
  %1501 = add nsw i32 %1496, -1
  %1502 = zext nneg i32 %1501 to i64
  %1503 = lshr i64 %1470, %1502
  %1504 = lshr i64 %1503, 1
  %1505 = trunc nuw nsw i64 %1504 to i32
  br label %__block_stub_0.6.exit

1506:                                             ; preds = %Handler_0x1d90.exit.i48
  unreachable

__block_stub_0.6.exit:                            ; preds = %1471, %1473, %1475, %1477, %1479, %1481, %1484, %1492, %1495, %1498, %1500
  %1507 = phi i32 [ %1499, %1498 ], [ %1472, %1471 ], [ %1474, %1473 ], [ %1476, %1475 ], [ %1478, %1477 ], [ %1480, %1479 ], [ %1483, %1481 ], [ %1381, %1484 ], [ %1494, %1492 ], [ %1381, %1495 ], [ %1505, %1500 ]
  store i16 %1022, ptr %406, align 1, !alias.scope !3369
  %1508 = load i16, ptr %1166, align 1, !alias.scope !3372
  %1509 = zext i16 %1508 to i32
  store i32 %1509, ptr %10, align 1, !alias.scope !3375
  %1510 = zext i32 %1465 to i64
  switch i64 %1173, label %1546 [
    i64 0, label %1511
    i64 1, label %1513
    i64 2, label %1515
    i64 3, label %1517
    i64 4, label %1519
    i64 5, label %1521
    i64 6, label %1524
    i64 7, label %1535
  ]

1511:                                             ; preds = %__block_stub_0.6.exit
  %1512 = add i32 %1465, %1169
  br label %Handler_0x1d90.exit.i52

1513:                                             ; preds = %__block_stub_0.6.exit
  %1514 = sub i32 %1465, %1169
  br label %Handler_0x1d90.exit.i52

1515:                                             ; preds = %__block_stub_0.6.exit
  %1516 = and i32 %1465, %1169
  br label %Handler_0x1d90.exit.i52

1517:                                             ; preds = %__block_stub_0.6.exit
  %1518 = or i32 %1465, %1169
  br label %Handler_0x1d90.exit.i52

1519:                                             ; preds = %__block_stub_0.6.exit
  %1520 = xor i32 %1465, %1169
  br label %Handler_0x1d90.exit.i52

1521:                                             ; preds = %__block_stub_0.6.exit
  %1522 = and i32 %1465, 65535
  %1523 = xor i32 %1522, 65535
  br label %Handler_0x1d90.exit.i52

1524:                                             ; preds = %__block_stub_0.6.exit
  %1525 = and i32 %1169, 15
  %1526 = trunc nuw nsw i32 %1525 to i8
  switch i8 %1526, label %1527 [
    i8 0, label %Handler_0x1d90.exit.i52
    i8 1, label %1532
  ]

1527:                                             ; preds = %1524
  %1528 = add nsw i32 %1525, -1
  %1529 = zext nneg i32 %1528 to i64
  %1530 = shl nuw nsw i64 %1510, %1529
  %1531 = trunc i64 %1530 to i32
  br label %1532

1532:                                             ; preds = %1527, %1524
  %1533 = phi i32 [ %1531, %1527 ], [ %1465, %1524 ]
  %1534 = shl i32 %1533, 1
  br label %Handler_0x1d90.exit.i52

1535:                                             ; preds = %__block_stub_0.6.exit
  %1536 = and i32 %1169, 15
  %1537 = trunc nuw nsw i32 %1536 to i8
  switch i8 %1537, label %1540 [
    i8 0, label %Handler_0x1d90.exit.i52
    i8 1, label %1538
  ]

1538:                                             ; preds = %1535
  %1539 = lshr i32 %1465, 1
  br label %Handler_0x1d90.exit.i52

1540:                                             ; preds = %1535
  %1541 = add nsw i32 %1536, -1
  %1542 = zext nneg i32 %1541 to i64
  %1543 = lshr i64 %1510, %1542
  %1544 = lshr i64 %1543, 1
  %1545 = trunc nuw nsw i64 %1544 to i32
  br label %Handler_0x1d90.exit.i52

1546:                                             ; preds = %__block_stub_0.6.exit
  unreachable

Handler_0x1d90.exit.i52:                          ; preds = %1511, %1513, %1515, %1517, %1519, %1521, %1524, %1532, %1535, %1538, %1540
  %1547 = phi i32 [ %1539, %1538 ], [ %1512, %1511 ], [ %1514, %1513 ], [ %1516, %1515 ], [ %1518, %1517 ], [ %1520, %1519 ], [ %1523, %1521 ], [ %1465, %1524 ], [ %1534, %1532 ], [ %1465, %1535 ], [ %1545, %1540 ]
  %1548 = load i64, ptr %66, align 1, !alias.scope !3378
  %1549 = load i32, ptr %68, align 1, !alias.scope !3381
  %1550 = trunc i32 %1549 to i16
  %1551 = getelementptr inbounds nuw i8, ptr %4, i64 %1548
  store i16 %1550, ptr %1551, align 1, !alias.scope !3384
  store i32 0, ptr %72, align 1, !alias.scope !3387
  store i32 %1021, ptr %127, align 1, !alias.scope !3390
  store i32 0, ptr %128, align 1, !alias.scope !3393
  store i32 %744, ptr %409, align 1, !alias.scope !3396
  store i32 %1028, ptr %129, align 1, !alias.scope !3399
  %1552 = zext i32 %1507 to i64
  switch i64 %1124, label %1588 [
    i64 0, label %1553
    i64 1, label %1555
    i64 2, label %1557
    i64 3, label %1559
    i64 4, label %1561
    i64 5, label %1563
    i64 6, label %1566
    i64 7, label %1577
  ]

1553:                                             ; preds = %Handler_0x1d90.exit.i52
  %1554 = add i32 %1507, %1029
  br label %__block_stub_0.5.exit

1555:                                             ; preds = %Handler_0x1d90.exit.i52
  %1556 = sub i32 %1507, %1029
  br label %__block_stub_0.5.exit

1557:                                             ; preds = %Handler_0x1d90.exit.i52
  %1558 = and i32 %1507, %1029
  br label %__block_stub_0.5.exit

1559:                                             ; preds = %Handler_0x1d90.exit.i52
  %1560 = or i32 %1507, %1029
  br label %__block_stub_0.5.exit

1561:                                             ; preds = %Handler_0x1d90.exit.i52
  %1562 = xor i32 %1507, %1029
  br label %__block_stub_0.5.exit

1563:                                             ; preds = %Handler_0x1d90.exit.i52
  %1564 = and i32 %1507, 65535
  %1565 = xor i32 %1564, 65535
  br label %__block_stub_0.5.exit

1566:                                             ; preds = %Handler_0x1d90.exit.i52
  %1567 = and i32 %1029, 15
  %1568 = trunc nuw nsw i32 %1567 to i8
  switch i8 %1568, label %1569 [
    i8 0, label %__block_stub_0.5.exit
    i8 1, label %1574
  ]

1569:                                             ; preds = %1566
  %1570 = add nsw i32 %1567, -1
  %1571 = zext nneg i32 %1570 to i64
  %1572 = shl nuw nsw i64 %1552, %1571
  %1573 = trunc i64 %1572 to i32
  br label %1574

1574:                                             ; preds = %1569, %1566
  %1575 = phi i32 [ %1573, %1569 ], [ %1507, %1566 ]
  %1576 = shl i32 %1575, 1
  br label %__block_stub_0.5.exit

1577:                                             ; preds = %Handler_0x1d90.exit.i52
  %1578 = and i32 %1029, 15
  %1579 = trunc nuw nsw i32 %1578 to i8
  switch i8 %1579, label %1582 [
    i8 0, label %__block_stub_0.5.exit
    i8 1, label %1580
  ]

1580:                                             ; preds = %1577
  %1581 = lshr i32 %1507, 1
  br label %__block_stub_0.5.exit

1582:                                             ; preds = %1577
  %1583 = add nsw i32 %1578, -1
  %1584 = zext nneg i32 %1583 to i64
  %1585 = lshr i64 %1552, %1584
  %1586 = lshr i64 %1585, 1
  %1587 = trunc nuw nsw i64 %1586 to i32
  br label %__block_stub_0.5.exit

1588:                                             ; preds = %Handler_0x1d90.exit.i52
  unreachable

__block_stub_0.5.exit:                            ; preds = %1553, %1555, %1557, %1559, %1561, %1563, %1566, %1574, %1577, %1580, %1582
  %1589 = phi i32 [ %1581, %1580 ], [ %1554, %1553 ], [ %1556, %1555 ], [ %1558, %1557 ], [ %1560, %1559 ], [ %1562, %1561 ], [ %1565, %1563 ], [ %1507, %1566 ], [ %1576, %1574 ], [ %1507, %1577 ], [ %1587, %1582 ]
  store i32 %1589, ptr %134, align 1, !alias.scope !3402
  store i8 %1164, ptr %333, align 1, !alias.scope !3405
  store i8 %1073, ptr %338, align 1, !alias.scope !3408
  store i8 %1076, ptr %408, align 1, !alias.scope !3411
  store i32 %443, ptr %73, align 1, !alias.scope !3414
  store i16 %1022, ptr %342, align 1, !alias.scope !3417
  %1590 = load i16, ptr %1166, align 1, !alias.scope !3420
  %1591 = zext i16 %1590 to i32
  store i32 %1591, ptr %10, align 1, !alias.scope !3423
  store i32 2, ptr %11, align 1, !alias.scope !3426
  %1592 = zext i32 %1547 to i64
  switch i64 %1173, label %1628 [
    i64 0, label %1593
    i64 1, label %1595
    i64 2, label %1597
    i64 3, label %1599
    i64 4, label %1601
    i64 5, label %1603
    i64 6, label %1606
    i64 7, label %1617
  ]

1593:                                             ; preds = %__block_stub_0.5.exit
  %1594 = add i32 %1547, %1169
  br label %Handler_0x1d90.exit.i56

1595:                                             ; preds = %__block_stub_0.5.exit
  %1596 = sub i32 %1547, %1169
  br label %Handler_0x1d90.exit.i56

1597:                                             ; preds = %__block_stub_0.5.exit
  %1598 = and i32 %1547, %1169
  br label %Handler_0x1d90.exit.i56

1599:                                             ; preds = %__block_stub_0.5.exit
  %1600 = or i32 %1547, %1169
  br label %Handler_0x1d90.exit.i56

1601:                                             ; preds = %__block_stub_0.5.exit
  %1602 = xor i32 %1547, %1169
  br label %Handler_0x1d90.exit.i56

1603:                                             ; preds = %__block_stub_0.5.exit
  %1604 = and i32 %1547, 65535
  %1605 = xor i32 %1604, 65535
  br label %Handler_0x1d90.exit.i56

1606:                                             ; preds = %__block_stub_0.5.exit
  %1607 = and i32 %1169, 15
  %1608 = trunc nuw nsw i32 %1607 to i8
  switch i8 %1608, label %1609 [
    i8 0, label %Handler_0x1d90.exit.i56
    i8 1, label %1614
  ]

1609:                                             ; preds = %1606
  %1610 = add nsw i32 %1607, -1
  %1611 = zext nneg i32 %1610 to i64
  %1612 = shl nuw nsw i64 %1592, %1611
  %1613 = trunc i64 %1612 to i32
  br label %1614

1614:                                             ; preds = %1609, %1606
  %1615 = phi i32 [ %1613, %1609 ], [ %1547, %1606 ]
  %1616 = shl i32 %1615, 1
  br label %Handler_0x1d90.exit.i56

1617:                                             ; preds = %__block_stub_0.5.exit
  %1618 = and i32 %1169, 15
  %1619 = trunc nuw nsw i32 %1618 to i8
  switch i8 %1619, label %1622 [
    i8 0, label %Handler_0x1d90.exit.i56
    i8 1, label %1620
  ]

1620:                                             ; preds = %1617
  %1621 = lshr i32 %1547, 1
  br label %Handler_0x1d90.exit.i56

1622:                                             ; preds = %1617
  %1623 = add nsw i32 %1618, -1
  %1624 = zext nneg i32 %1623 to i64
  %1625 = lshr i64 %1592, %1624
  %1626 = lshr i64 %1625, 1
  %1627 = trunc nuw nsw i64 %1626 to i32
  br label %Handler_0x1d90.exit.i56

1628:                                             ; preds = %__block_stub_0.5.exit
  unreachable

Handler_0x1d90.exit.i56:                          ; preds = %1593, %1595, %1597, %1599, %1601, %1603, %1606, %1614, %1617, %1620, %1622
  %1629 = phi i32 [ %1621, %1620 ], [ %1594, %1593 ], [ %1596, %1595 ], [ %1598, %1597 ], [ %1600, %1599 ], [ %1602, %1601 ], [ %1605, %1603 ], [ %1547, %1606 ], [ %1616, %1614 ], [ %1547, %1617 ], [ %1627, %1622 ]
  store i32 %1629, ptr %14, align 1, !alias.scope !3429
  store i32 %447, ptr %58, align 1, !alias.scope !3432
  %1630 = load i64, ptr %66, align 1, !alias.scope !3435
  %1631 = load i32, ptr %68, align 1, !alias.scope !3438
  %1632 = trunc i32 %1631 to i16
  %1633 = getelementptr inbounds nuw i8, ptr %4, i64 %1630
  store i16 %1632, ptr %1633, align 1, !alias.scope !3441
  %1634 = load i64, ptr %389, align 1, !alias.scope !3444
  %1635 = getelementptr inbounds nuw i8, ptr %4, i64 %1634
  %1636 = load i16, ptr %1635, align 1, !alias.scope !3447
  %1637 = zext i16 %1636 to i32
  store i32 %1637, ptr %390, align 1, !alias.scope !3450
  %1638 = load i32, ptr %394, align 1, !alias.scope !3453
  %1639 = zext i32 %1638 to i64
  %1640 = add nuw nsw i64 %1639, 2
  %1641 = load i32, ptr %395, align 1, !alias.scope !3456
  %1642 = zext i32 %1641 to i64
  %1643 = icmp samesign ugt i64 %1640, %1642
  br i1 %1643, label %inst_0x1dba.i1.i, label %Handler_0x1d90.exit2.i

inst_0x1dba.i1.i:                                 ; preds = %Handler_0x1d90.exit.i56
  tail call void @exit(i32 1) #15
  unreachable

Handler_0x1d90.exit2.i:                           ; preds = %Handler_0x1d90.exit.i56
  %1644 = load i32, ptr %411, align 1, !alias.scope !3459
  %1645 = zext i32 %1644 to i64
  %1646 = load i64, ptr %412, align 1, !alias.scope !3462
  %1647 = getelementptr i8, ptr %4, i64 %1646
  %1648 = getelementptr i8, ptr %1647, i64 %1645
  %1649 = load i8, ptr %1648, align 1, !alias.scope !3465
  %1650 = zext i8 %1649 to i32
  store i32 %1650, ptr %182, align 1, !alias.scope !3468
  switch i64 %1173, label %1686 [
    i64 0, label %1651
    i64 1, label %1653
    i64 2, label %1655
    i64 3, label %1657
    i64 4, label %1659
    i64 5, label %1661
    i64 6, label %1664
    i64 7, label %1675
  ]

1651:                                             ; preds = %Handler_0x1d90.exit2.i
  %1652 = add i32 %865, %783
  br label %Handler_0x1a30.exit3.i

1653:                                             ; preds = %Handler_0x1d90.exit2.i
  %1654 = sub i32 %783, %865
  br label %Handler_0x1a30.exit3.i

1655:                                             ; preds = %Handler_0x1d90.exit2.i
  %1656 = and i32 %865, %783
  br label %Handler_0x1a30.exit3.i

1657:                                             ; preds = %Handler_0x1d90.exit2.i
  %1658 = or i32 %865, %783
  br label %Handler_0x1a30.exit3.i

1659:                                             ; preds = %Handler_0x1d90.exit2.i
  %1660 = xor i32 %865, %783
  br label %Handler_0x1a30.exit3.i

1661:                                             ; preds = %Handler_0x1d90.exit2.i
  %1662 = and i32 %783, 65535
  %1663 = xor i32 %1662, 65535
  br label %Handler_0x1a30.exit3.i

1664:                                             ; preds = %Handler_0x1d90.exit2.i
  %1665 = and i32 %865, 15
  %1666 = trunc nuw nsw i32 %1665 to i8
  switch i8 %1666, label %1667 [
    i8 0, label %Handler_0x1a30.exit3.i
    i8 1, label %1672
  ]

1667:                                             ; preds = %1664
  %1668 = add nsw i32 %1665, -1
  %1669 = zext nneg i32 %1668 to i64
  %1670 = shl nuw nsw i64 %791, %1669
  %1671 = trunc i64 %1670 to i32
  br label %1672

1672:                                             ; preds = %1667, %1664
  %1673 = phi i32 [ %1671, %1667 ], [ %783, %1664 ]
  %1674 = shl i32 %1673, 1
  br label %Handler_0x1a30.exit3.i

1675:                                             ; preds = %Handler_0x1d90.exit2.i
  %1676 = and i32 %865, 15
  %1677 = trunc nuw nsw i32 %1676 to i8
  switch i8 %1677, label %1680 [
    i8 0, label %Handler_0x1a30.exit3.i
    i8 1, label %1678
  ]

1678:                                             ; preds = %1675
  %1679 = lshr i32 %783, 1
  br label %Handler_0x1a30.exit3.i

1680:                                             ; preds = %1675
  %1681 = add nsw i32 %1676, -1
  %1682 = zext nneg i32 %1681 to i64
  %1683 = lshr i64 %791, %1682
  %1684 = lshr i64 %1683, 1
  %1685 = trunc nuw nsw i64 %1684 to i32
  br label %Handler_0x1a30.exit3.i

1686:                                             ; preds = %Handler_0x1d90.exit2.i
  unreachable

Handler_0x1a30.exit3.i:                           ; preds = %1680, %1678, %1675, %1672, %1664, %1661, %1659, %1657, %1655, %1653, %1651
  %1687 = phi i32 [ %1679, %1678 ], [ %1652, %1651 ], [ %1654, %1653 ], [ %1656, %1655 ], [ %1658, %1657 ], [ %1660, %1659 ], [ %1663, %1661 ], [ %783, %1664 ], [ %1674, %1672 ], [ %783, %1675 ], [ %1685, %1680 ]
  %1688 = load i32, ptr %234, align 1, !alias.scope !3471
  %1689 = zext i32 %1688 to i64
  %1690 = getelementptr i8, ptr %1647, i64 %1689
  %1691 = load i8, ptr %1690, align 1, !alias.scope !3474
  %1692 = zext i8 %1691 to i32
  store i32 %1692, ptr %234, align 1, !alias.scope !3477
  %1693 = zext i32 %1687 to i64
  switch i64 %1032, label %1729 [
    i64 0, label %1694
    i64 1, label %1696
    i64 2, label %1698
    i64 3, label %1700
    i64 4, label %1702
    i64 5, label %1704
    i64 6, label %1707
    i64 7, label %1718
  ]

1694:                                             ; preds = %Handler_0x1a30.exit3.i
  %1695 = add i32 %1687, %865
  br label %Handler_0x1a30.exit4.i57

1696:                                             ; preds = %Handler_0x1a30.exit3.i
  %1697 = sub i32 %1687, %865
  br label %Handler_0x1a30.exit4.i57

1698:                                             ; preds = %Handler_0x1a30.exit3.i
  %1699 = and i32 %1687, %865
  br label %Handler_0x1a30.exit4.i57

1700:                                             ; preds = %Handler_0x1a30.exit3.i
  %1701 = or i32 %1687, %865
  br label %Handler_0x1a30.exit4.i57

1702:                                             ; preds = %Handler_0x1a30.exit3.i
  %1703 = xor i32 %1687, %865
  br label %Handler_0x1a30.exit4.i57

1704:                                             ; preds = %Handler_0x1a30.exit3.i
  %1705 = and i32 %1687, 65535
  %1706 = xor i32 %1705, 65535
  br label %Handler_0x1a30.exit4.i57

1707:                                             ; preds = %Handler_0x1a30.exit3.i
  %1708 = and i32 %865, 15
  %1709 = trunc nuw nsw i32 %1708 to i8
  switch i8 %1709, label %1710 [
    i8 0, label %Handler_0x1a30.exit4.i57
    i8 1, label %1715
  ]

1710:                                             ; preds = %1707
  %1711 = add nsw i32 %1708, -1
  %1712 = zext nneg i32 %1711 to i64
  %1713 = shl nuw nsw i64 %1693, %1712
  %1714 = trunc i64 %1713 to i32
  br label %1715

1715:                                             ; preds = %1710, %1707
  %1716 = phi i32 [ %1714, %1710 ], [ %1687, %1707 ]
  %1717 = shl i32 %1716, 1
  br label %Handler_0x1a30.exit4.i57

1718:                                             ; preds = %Handler_0x1a30.exit3.i
  %1719 = and i32 %865, 15
  %1720 = trunc nuw nsw i32 %1719 to i8
  switch i8 %1720, label %1723 [
    i8 0, label %Handler_0x1a30.exit4.i57
    i8 1, label %1721
  ]

1721:                                             ; preds = %1718
  %1722 = lshr i32 %1687, 1
  br label %Handler_0x1a30.exit4.i57

1723:                                             ; preds = %1718
  %1724 = add nsw i32 %1719, -1
  %1725 = zext nneg i32 %1724 to i64
  %1726 = lshr i64 %1693, %1725
  %1727 = lshr i64 %1726, 1
  %1728 = trunc nuw nsw i64 %1727 to i32
  br label %Handler_0x1a30.exit4.i57

1729:                                             ; preds = %Handler_0x1a30.exit3.i
  unreachable

Handler_0x1a30.exit4.i57:                         ; preds = %1723, %1721, %1718, %1715, %1707, %1704, %1702, %1700, %1698, %1696, %1694
  %1730 = phi i32 [ %1722, %1721 ], [ %1695, %1694 ], [ %1697, %1696 ], [ %1699, %1698 ], [ %1701, %1700 ], [ %1703, %1702 ], [ %1706, %1704 ], [ %1687, %1707 ], [ %1717, %1715 ], [ %1687, %1718 ], [ %1728, %1723 ]
  store i32 %1730, ptr %233, align 1, !alias.scope !3480
  %1731 = zext i32 %1589 to i64
  %1732 = load i64, ptr %285, align 1, !alias.scope !3483
  %1733 = add i64 %1732, -6368
  %1734 = tail call i64 @llvm.fshl.i64(i64 %1733, i64 %1733, i64 60)
  switch i64 %1734, label %1770 [
    i64 0, label %1735
    i64 1, label %1737
    i64 2, label %1739
    i64 3, label %1741
    i64 4, label %1743
    i64 5, label %1745
    i64 6, label %1748
    i64 7, label %1759
  ]

1735:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1736 = add i32 %1730, %1589
  br label %Handler_0x1a30.exit5.i58

1737:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1738 = sub i32 %1589, %1730
  br label %Handler_0x1a30.exit5.i58

1739:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1740 = and i32 %1730, %1589
  br label %Handler_0x1a30.exit5.i58

1741:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1742 = or i32 %1730, %1589
  br label %Handler_0x1a30.exit5.i58

1743:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1744 = xor i32 %1730, %1589
  br label %Handler_0x1a30.exit5.i58

1745:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1746 = and i32 %1589, 65535
  %1747 = xor i32 %1746, 65535
  br label %Handler_0x1a30.exit5.i58

1748:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1749 = and i32 %1730, 15
  %1750 = trunc nuw nsw i32 %1749 to i8
  switch i8 %1750, label %1751 [
    i8 0, label %Handler_0x1a30.exit5.i58
    i8 1, label %1756
  ]

1751:                                             ; preds = %1748
  %1752 = add nsw i32 %1749, -1
  %1753 = zext nneg i32 %1752 to i64
  %1754 = shl nuw nsw i64 %1731, %1753
  %1755 = trunc i64 %1754 to i32
  br label %1756

1756:                                             ; preds = %1751, %1748
  %1757 = phi i32 [ %1755, %1751 ], [ %1589, %1748 ]
  %1758 = shl i32 %1757, 1
  br label %Handler_0x1a30.exit5.i58

1759:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1760 = and i32 %1730, 15
  %1761 = trunc nuw nsw i32 %1760 to i8
  switch i8 %1761, label %1764 [
    i8 0, label %Handler_0x1a30.exit5.i58
    i8 1, label %1762
  ]

1762:                                             ; preds = %1759
  %1763 = lshr i32 %1589, 1
  br label %Handler_0x1a30.exit5.i58

1764:                                             ; preds = %1759
  %1765 = add nsw i32 %1760, -1
  %1766 = zext nneg i32 %1765 to i64
  %1767 = lshr i64 %1731, %1766
  %1768 = lshr i64 %1767, 1
  %1769 = trunc nuw nsw i64 %1768 to i32
  br label %Handler_0x1a30.exit5.i58

1770:                                             ; preds = %Handler_0x1a30.exit4.i57
  unreachable

Handler_0x1a30.exit5.i58:                         ; preds = %1764, %1762, %1759, %1756, %1748, %1745, %1743, %1741, %1739, %1737, %1735
  %1771 = phi i32 [ %1763, %1762 ], [ %1736, %1735 ], [ %1738, %1737 ], [ %1740, %1739 ], [ %1742, %1741 ], [ %1744, %1743 ], [ %1747, %1745 ], [ %1589, %1748 ], [ %1758, %1756 ], [ %1589, %1759 ], [ %1769, %1764 ]
  store i32 %1771, ptr %134, align 1, !alias.scope !3486
  store i32 2, ptr %192, align 1, !alias.scope !3489
  switch i64 %1173, label %1807 [
    i64 0, label %1772
    i64 1, label %1774
    i64 2, label %1776
    i64 3, label %1778
    i64 4, label %1780
    i64 5, label %1782
    i64 6, label %1785
    i64 7, label %1796
  ]

1772:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1773 = add i32 %865, %783
  br label %__block_stub_0.21.exit

1774:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1775 = sub i32 %783, %865
  br label %__block_stub_0.21.exit

1776:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1777 = and i32 %865, %783
  br label %__block_stub_0.21.exit

1778:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1779 = or i32 %865, %783
  br label %__block_stub_0.21.exit

1780:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1781 = xor i32 %865, %783
  br label %__block_stub_0.21.exit

1782:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1783 = and i32 %783, 65535
  %1784 = xor i32 %1783, 65535
  br label %__block_stub_0.21.exit

1785:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1786 = and i32 %865, 15
  %1787 = trunc nuw nsw i32 %1786 to i8
  switch i8 %1787, label %1788 [
    i8 0, label %__block_stub_0.21.exit
    i8 1, label %1793
  ]

1788:                                             ; preds = %1785
  %1789 = add nsw i32 %1786, -1
  %1790 = zext nneg i32 %1789 to i64
  %1791 = shl nuw nsw i64 %791, %1790
  %1792 = trunc i64 %1791 to i32
  br label %1793

1793:                                             ; preds = %1788, %1785
  %1794 = phi i32 [ %1792, %1788 ], [ %783, %1785 ]
  %1795 = shl i32 %1794, 1
  br label %__block_stub_0.21.exit

1796:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1797 = and i32 %865, 15
  %1798 = trunc nuw nsw i32 %1797 to i8
  switch i8 %1798, label %1801 [
    i8 0, label %__block_stub_0.21.exit
    i8 1, label %1799
  ]

1799:                                             ; preds = %1796
  %1800 = lshr i32 %783, 1
  br label %__block_stub_0.21.exit

1801:                                             ; preds = %1796
  %1802 = add nsw i32 %1797, -1
  %1803 = zext nneg i32 %1802 to i64
  %1804 = lshr i64 %791, %1803
  %1805 = lshr i64 %1804, 1
  %1806 = trunc nuw nsw i64 %1805 to i32
  br label %__block_stub_0.21.exit

1807:                                             ; preds = %Handler_0x1a30.exit5.i58
  unreachable

__block_stub_0.21.exit:                           ; preds = %1772, %1774, %1776, %1778, %1780, %1782, %1785, %1793, %1796, %1799, %1801
  %1808 = phi i32 [ %1800, %1799 ], [ %1773, %1772 ], [ %1775, %1774 ], [ %1777, %1776 ], [ %1779, %1778 ], [ %1781, %1780 ], [ %1784, %1782 ], [ %783, %1785 ], [ %1795, %1793 ], [ %783, %1796 ], [ %1806, %1801 ]
  store i32 %1808, ptr %391, align 1, !alias.scope !3492
  store i32 %550, ptr %393, align 1, !alias.scope !3495
  %1809 = load i64, ptr %402, align 1, !alias.scope !3498
  %1810 = load i32, ptr %403, align 1, !alias.scope !3501
  %1811 = trunc i32 %1810 to i16
  %1812 = getelementptr inbounds nuw i8, ptr %4, i64 %1809
  store i16 %1811, ptr %1812, align 1, !alias.scope !3504
  store i16 %1022, ptr %406, align 1, !alias.scope !3507
  store i16 12, ptr %0, align 2, !alias.scope !2745
  store i16 12, ptr %1, align 2, !alias.scope !2745
  store i16 8, ptr %2, align 2, !alias.scope !2745
  store i16 1, ptr %3, align 2, !alias.scope !2745
  store i16 106, ptr %4, align 2, !alias.scope !2745
  %1813 = load i16, ptr %1166, align 1, !alias.scope !3510
  %1814 = zext i16 %1813 to i32
  store i32 %1814, ptr %10, align 1, !alias.scope !3513
  store i32 1, ptr %11, align 1, !alias.scope !3516
  %1815 = zext i32 %1629 to i64
  switch i64 %1173, label %1838 [
    i64 0, label %1839
    i64 1, label %1851
    i64 2, label %1863
    i64 3, label %1875
    i64 4, label %1887
    i64 5, label %1899
    i64 6, label %1816
    i64 7, label %1827
  ]

1816:                                             ; preds = %__block_stub_0.21.exit
  %1817 = and i32 %1169, 15
  %1818 = trunc nuw nsw i32 %1817 to i8
  switch i8 %1818, label %1819 [
    i8 0, label %1913
    i8 1, label %1824
  ]

1819:                                             ; preds = %1816
  %1820 = add nsw i32 %1817, -1
  %1821 = zext nneg i32 %1820 to i64
  %1822 = shl nuw nsw i64 %1815, %1821
  %1823 = trunc i64 %1822 to i32
  br label %1824

1824:                                             ; preds = %1819, %1816
  %1825 = phi i32 [ %1823, %1819 ], [ %1629, %1816 ]
  %1826 = shl i32 %1825, 1
  br label %1913

1827:                                             ; preds = %__block_stub_0.21.exit
  %1828 = and i32 %1169, 15
  %1829 = trunc nuw nsw i32 %1828 to i8
  switch i8 %1829, label %1832 [
    i8 0, label %1934
    i8 1, label %1830
  ]

1830:                                             ; preds = %1827
  %1831 = lshr i32 %1629, 1
  br label %1934

1832:                                             ; preds = %1827
  %1833 = add nsw i32 %1828, -1
  %1834 = zext nneg i32 %1833 to i64
  %1835 = lshr i64 %1815, %1834
  %1836 = lshr i64 %1835, 1
  %1837 = trunc nuw nsw i64 %1836 to i32
  br label %1934

1838:                                             ; preds = %__block_stub_0.21.exit
  unreachable

1839:                                             ; preds = %__block_stub_0.21.exit
  %1840 = add i32 %1629, %1169
  store i32 %1840, ptr %14, align 1, !alias.scope !3519
  store i32 %447, ptr %58, align 1, !alias.scope !3522
  %1841 = load i64, ptr %66, align 1, !alias.scope !3525
  %1842 = load i32, ptr %68, align 1, !alias.scope !3528
  %1843 = trunc i32 %1842 to i16
  %1844 = getelementptr inbounds nuw i8, ptr %4, i64 %1841
  store i16 %1843, ptr %1844, align 1, !alias.scope !3531
  %1845 = load i16, ptr %1635, align 1, !alias.scope !3534
  %1846 = zext i16 %1845 to i32
  store i32 %1846, ptr %390, align 1, !alias.scope !3537
  %1847 = load i8, ptr %1648, align 1, !alias.scope !3540
  %1848 = zext i8 %1847 to i32
  store i32 %1848, ptr %182, align 1, !alias.scope !3543
  %1849 = zext i32 %1808 to i64
  %1850 = add i32 %1808, %865
  br label %Handler_0x1a30.exit3.i64

1851:                                             ; preds = %__block_stub_0.21.exit
  %1852 = sub i32 %1629, %1169
  store i32 %1852, ptr %14, align 1, !alias.scope !3519
  store i32 %447, ptr %58, align 1, !alias.scope !3522
  %1853 = load i64, ptr %66, align 1, !alias.scope !3525
  %1854 = load i32, ptr %68, align 1, !alias.scope !3528
  %1855 = trunc i32 %1854 to i16
  %1856 = getelementptr inbounds nuw i8, ptr %4, i64 %1853
  store i16 %1855, ptr %1856, align 1, !alias.scope !3531
  %1857 = load i16, ptr %1635, align 1, !alias.scope !3534
  %1858 = zext i16 %1857 to i32
  store i32 %1858, ptr %390, align 1, !alias.scope !3537
  %1859 = load i8, ptr %1648, align 1, !alias.scope !3540
  %1860 = zext i8 %1859 to i32
  store i32 %1860, ptr %182, align 1, !alias.scope !3543
  %1861 = zext i32 %1808 to i64
  %1862 = sub i32 %1808, %865
  br label %Handler_0x1a30.exit3.i64

1863:                                             ; preds = %__block_stub_0.21.exit
  %1864 = and i32 %1629, %1169
  store i32 %1864, ptr %14, align 1, !alias.scope !3519
  store i32 %447, ptr %58, align 1, !alias.scope !3522
  %1865 = load i64, ptr %66, align 1, !alias.scope !3525
  %1866 = load i32, ptr %68, align 1, !alias.scope !3528
  %1867 = trunc i32 %1866 to i16
  %1868 = getelementptr inbounds nuw i8, ptr %4, i64 %1865
  store i16 %1867, ptr %1868, align 1, !alias.scope !3531
  %1869 = load i16, ptr %1635, align 1, !alias.scope !3534
  %1870 = zext i16 %1869 to i32
  store i32 %1870, ptr %390, align 1, !alias.scope !3537
  %1871 = load i8, ptr %1648, align 1, !alias.scope !3540
  %1872 = zext i8 %1871 to i32
  store i32 %1872, ptr %182, align 1, !alias.scope !3543
  %1873 = zext i32 %1808 to i64
  %1874 = and i32 %1808, %865
  br label %Handler_0x1a30.exit3.i64

1875:                                             ; preds = %__block_stub_0.21.exit
  %1876 = or i32 %1629, %1169
  store i32 %1876, ptr %14, align 1, !alias.scope !3519
  store i32 %447, ptr %58, align 1, !alias.scope !3522
  %1877 = load i64, ptr %66, align 1, !alias.scope !3525
  %1878 = load i32, ptr %68, align 1, !alias.scope !3528
  %1879 = trunc i32 %1878 to i16
  %1880 = getelementptr inbounds nuw i8, ptr %4, i64 %1877
  store i16 %1879, ptr %1880, align 1, !alias.scope !3531
  %1881 = load i16, ptr %1635, align 1, !alias.scope !3534
  %1882 = zext i16 %1881 to i32
  store i32 %1882, ptr %390, align 1, !alias.scope !3537
  %1883 = load i8, ptr %1648, align 1, !alias.scope !3540
  %1884 = zext i8 %1883 to i32
  store i32 %1884, ptr %182, align 1, !alias.scope !3543
  %1885 = zext i32 %1808 to i64
  %1886 = or i32 %1808, %865
  br label %Handler_0x1a30.exit3.i64

1887:                                             ; preds = %__block_stub_0.21.exit
  %1888 = xor i32 %1629, %1169
  store i32 %1888, ptr %14, align 1, !alias.scope !3519
  store i32 %447, ptr %58, align 1, !alias.scope !3522
  %1889 = load i64, ptr %66, align 1, !alias.scope !3525
  %1890 = load i32, ptr %68, align 1, !alias.scope !3528
  %1891 = trunc i32 %1890 to i16
  %1892 = getelementptr inbounds nuw i8, ptr %4, i64 %1889
  store i16 %1891, ptr %1892, align 1, !alias.scope !3531
  %1893 = load i16, ptr %1635, align 1, !alias.scope !3534
  %1894 = zext i16 %1893 to i32
  store i32 %1894, ptr %390, align 1, !alias.scope !3537
  %1895 = load i8, ptr %1648, align 1, !alias.scope !3540
  %1896 = zext i8 %1895 to i32
  store i32 %1896, ptr %182, align 1, !alias.scope !3543
  %1897 = zext i32 %1808 to i64
  %1898 = xor i32 %1808, %865
  br label %Handler_0x1a30.exit3.i64

1899:                                             ; preds = %__block_stub_0.21.exit
  %1900 = and i32 %1629, 65535
  %1901 = xor i32 %1900, 65535
  store i32 %1901, ptr %14, align 1, !alias.scope !3519
  store i32 %447, ptr %58, align 1, !alias.scope !3522
  %1902 = load i64, ptr %66, align 1, !alias.scope !3525
  %1903 = load i32, ptr %68, align 1, !alias.scope !3528
  %1904 = trunc i32 %1903 to i16
  %1905 = getelementptr inbounds nuw i8, ptr %4, i64 %1902
  store i16 %1904, ptr %1905, align 1, !alias.scope !3531
  %1906 = load i16, ptr %1635, align 1, !alias.scope !3534
  %1907 = zext i16 %1906 to i32
  store i32 %1907, ptr %390, align 1, !alias.scope !3537
  %1908 = load i8, ptr %1648, align 1, !alias.scope !3540
  %1909 = zext i8 %1908 to i32
  store i32 %1909, ptr %182, align 1, !alias.scope !3543
  %1910 = zext i32 %1808 to i64
  %1911 = and i32 %1808, 65535
  %1912 = xor i32 %1911, 65535
  br label %Handler_0x1a30.exit3.i64

1913:                                             ; preds = %1824, %1816
  %1914 = phi i32 [ %1629, %1816 ], [ %1826, %1824 ]
  store i32 %1914, ptr %14, align 1, !alias.scope !3519
  store i32 %447, ptr %58, align 1, !alias.scope !3522
  %1915 = load i64, ptr %66, align 1, !alias.scope !3525
  %1916 = load i32, ptr %68, align 1, !alias.scope !3528
  %1917 = trunc i32 %1916 to i16
  %1918 = getelementptr inbounds nuw i8, ptr %4, i64 %1915
  store i16 %1917, ptr %1918, align 1, !alias.scope !3531
  %1919 = load i16, ptr %1635, align 1, !alias.scope !3534
  %1920 = zext i16 %1919 to i32
  store i32 %1920, ptr %390, align 1, !alias.scope !3537
  %1921 = load i8, ptr %1648, align 1, !alias.scope !3540
  %1922 = zext i8 %1921 to i32
  store i32 %1922, ptr %182, align 1, !alias.scope !3543
  %1923 = zext i32 %1808 to i64
  %1924 = and i32 %865, 15
  %1925 = trunc nuw nsw i32 %1924 to i8
  switch i8 %1925, label %1926 [
    i8 0, label %Handler_0x1a30.exit3.i64
    i8 1, label %1931
  ]

1926:                                             ; preds = %1913
  %1927 = add nsw i32 %1924, -1
  %1928 = zext nneg i32 %1927 to i64
  %1929 = shl nuw nsw i64 %1923, %1928
  %1930 = trunc i64 %1929 to i32
  br label %1931

1931:                                             ; preds = %1926, %1913
  %1932 = phi i32 [ %1930, %1926 ], [ %1808, %1913 ]
  %1933 = shl i32 %1932, 1
  br label %Handler_0x1a30.exit3.i64

1934:                                             ; preds = %1832, %1830, %1827
  %1935 = phi i32 [ %1837, %1832 ], [ %1629, %1827 ], [ %1831, %1830 ]
  store i32 %1935, ptr %14, align 1, !alias.scope !3519
  store i32 %447, ptr %58, align 1, !alias.scope !3522
  %1936 = load i64, ptr %66, align 1, !alias.scope !3525
  %1937 = load i32, ptr %68, align 1, !alias.scope !3528
  %1938 = trunc i32 %1937 to i16
  %1939 = getelementptr inbounds nuw i8, ptr %4, i64 %1936
  store i16 %1938, ptr %1939, align 1, !alias.scope !3531
  %1940 = load i16, ptr %1635, align 1, !alias.scope !3534
  %1941 = zext i16 %1940 to i32
  store i32 %1941, ptr %390, align 1, !alias.scope !3537
  %1942 = load i8, ptr %1648, align 1, !alias.scope !3540
  %1943 = zext i8 %1942 to i32
  store i32 %1943, ptr %182, align 1, !alias.scope !3543
  %1944 = zext i32 %1808 to i64
  %1945 = and i32 %865, 15
  %1946 = trunc nuw nsw i32 %1945 to i8
  switch i8 %1946, label %1949 [
    i8 0, label %Handler_0x1a30.exit3.i64
    i8 1, label %1947
  ]

1947:                                             ; preds = %1934
  %1948 = lshr i32 %1808, 1
  br label %Handler_0x1a30.exit3.i64

1949:                                             ; preds = %1934
  %1950 = add nsw i32 %1945, -1
  %1951 = zext nneg i32 %1950 to i64
  %1952 = lshr i64 %1944, %1951
  %1953 = lshr i64 %1952, 1
  %1954 = trunc nuw nsw i64 %1953 to i32
  br label %Handler_0x1a30.exit3.i64

Handler_0x1a30.exit3.i64:                         ; preds = %1949, %1947, %1934, %1931, %1913, %1899, %1887, %1875, %1863, %1851, %1839
  %1955 = phi i64 [ %1944, %1947 ], [ %1849, %1839 ], [ %1861, %1851 ], [ %1873, %1863 ], [ %1885, %1875 ], [ %1897, %1887 ], [ %1910, %1899 ], [ %1923, %1913 ], [ %1923, %1931 ], [ %1944, %1934 ], [ %1944, %1949 ]
  %1956 = phi i32 [ %1943, %1947 ], [ %1848, %1839 ], [ %1860, %1851 ], [ %1872, %1863 ], [ %1884, %1875 ], [ %1896, %1887 ], [ %1909, %1899 ], [ %1922, %1913 ], [ %1922, %1931 ], [ %1943, %1934 ], [ %1943, %1949 ]
  %1957 = phi i32 [ %1935, %1947 ], [ %1840, %1839 ], [ %1852, %1851 ], [ %1864, %1863 ], [ %1876, %1875 ], [ %1888, %1887 ], [ %1901, %1899 ], [ %1914, %1913 ], [ %1914, %1931 ], [ %1935, %1934 ], [ %1935, %1949 ]
  %1958 = phi i32 [ %1948, %1947 ], [ %1850, %1839 ], [ %1862, %1851 ], [ %1874, %1863 ], [ %1886, %1875 ], [ %1898, %1887 ], [ %1912, %1899 ], [ %1808, %1913 ], [ %1933, %1931 ], [ %1808, %1934 ], [ %1954, %1949 ]
  %1959 = zext i8 %1691 to i64
  %1960 = getelementptr i8, ptr %1647, i64 %1959
  %1961 = load i8, ptr %1960, align 1, !alias.scope !3546
  %1962 = zext i8 %1961 to i32
  store i32 %1962, ptr %234, align 1, !alias.scope !3549
  %1963 = zext i32 %1958 to i64
  switch i64 %1032, label %1999 [
    i64 0, label %1964
    i64 1, label %1966
    i64 2, label %1968
    i64 3, label %1970
    i64 4, label %1972
    i64 5, label %1974
    i64 6, label %1977
    i64 7, label %1988
  ]

1964:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1965 = add i32 %1958, %865
  br label %Handler_0x1a30.exit4.i65

1966:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1967 = sub i32 %1958, %865
  br label %Handler_0x1a30.exit4.i65

1968:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1969 = and i32 %1958, %865
  br label %Handler_0x1a30.exit4.i65

1970:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1971 = or i32 %1958, %865
  br label %Handler_0x1a30.exit4.i65

1972:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1973 = xor i32 %1958, %865
  br label %Handler_0x1a30.exit4.i65

1974:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1975 = and i32 %1958, 65535
  %1976 = xor i32 %1975, 65535
  br label %Handler_0x1a30.exit4.i65

1977:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1978 = and i32 %865, 15
  %1979 = trunc nuw nsw i32 %1978 to i8
  switch i8 %1979, label %1980 [
    i8 0, label %Handler_0x1a30.exit4.i65
    i8 1, label %1985
  ]

1980:                                             ; preds = %1977
  %1981 = add nsw i32 %1978, -1
  %1982 = zext nneg i32 %1981 to i64
  %1983 = shl nuw nsw i64 %1963, %1982
  %1984 = trunc i64 %1983 to i32
  br label %1985

1985:                                             ; preds = %1980, %1977
  %1986 = phi i32 [ %1984, %1980 ], [ %1958, %1977 ]
  %1987 = shl i32 %1986, 1
  br label %Handler_0x1a30.exit4.i65

1988:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1989 = and i32 %865, 15
  %1990 = trunc nuw nsw i32 %1989 to i8
  switch i8 %1990, label %1993 [
    i8 0, label %Handler_0x1a30.exit4.i65
    i8 1, label %1991
  ]

1991:                                             ; preds = %1988
  %1992 = lshr i32 %1958, 1
  br label %Handler_0x1a30.exit4.i65

1993:                                             ; preds = %1988
  %1994 = add nsw i32 %1989, -1
  %1995 = zext nneg i32 %1994 to i64
  %1996 = lshr i64 %1963, %1995
  %1997 = lshr i64 %1996, 1
  %1998 = trunc nuw nsw i64 %1997 to i32
  br label %Handler_0x1a30.exit4.i65

1999:                                             ; preds = %Handler_0x1a30.exit3.i64
  unreachable

Handler_0x1a30.exit4.i65:                         ; preds = %1993, %1991, %1988, %1985, %1977, %1974, %1972, %1970, %1968, %1966, %1964
  %2000 = phi i32 [ %1992, %1991 ], [ %1965, %1964 ], [ %1967, %1966 ], [ %1969, %1968 ], [ %1971, %1970 ], [ %1973, %1972 ], [ %1976, %1974 ], [ %1958, %1977 ], [ %1987, %1985 ], [ %1958, %1988 ], [ %1998, %1993 ]
  store i32 %2000, ptr %233, align 1, !alias.scope !3552
  %2001 = zext i32 %1771 to i64
  switch i64 %1734, label %2037 [
    i64 0, label %2002
    i64 1, label %2004
    i64 2, label %2006
    i64 3, label %2008
    i64 4, label %2010
    i64 5, label %2012
    i64 6, label %2015
    i64 7, label %2026
  ]

2002:                                             ; preds = %Handler_0x1a30.exit4.i65
  %2003 = add i32 %2000, %1771
  br label %Handler_0x1a30.exit5.i66

2004:                                             ; preds = %Handler_0x1a30.exit4.i65
  %2005 = sub i32 %1771, %2000
  br label %Handler_0x1a30.exit5.i66

2006:                                             ; preds = %Handler_0x1a30.exit4.i65
  %2007 = and i32 %2000, %1771
  br label %Handler_0x1a30.exit5.i66

2008:                                             ; preds = %Handler_0x1a30.exit4.i65
  %2009 = or i32 %2000, %1771
  br label %Handler_0x1a30.exit5.i66

2010:                                             ; preds = %Handler_0x1a30.exit4.i65
  %2011 = xor i32 %2000, %1771
  br label %Handler_0x1a30.exit5.i66

2012:                                             ; preds = %Handler_0x1a30.exit4.i65
  %2013 = and i32 %1771, 65535
  %2014 = xor i32 %2013, 65535
  br label %Handler_0x1a30.exit5.i66

2015:                                             ; preds = %Handler_0x1a30.exit4.i65
  %2016 = and i32 %2000, 15
  %2017 = trunc nuw nsw i32 %2016 to i8
  switch i8 %2017, label %2018 [
    i8 0, label %Handler_0x1a30.exit5.i66
    i8 1, label %2023
  ]

2018:                                             ; preds = %2015
  %2019 = add nsw i32 %2016, -1
  %2020 = zext nneg i32 %2019 to i64
  %2021 = shl nuw nsw i64 %2001, %2020
  %2022 = trunc i64 %2021 to i32
  br label %2023

2023:                                             ; preds = %2018, %2015
  %2024 = phi i32 [ %2022, %2018 ], [ %1771, %2015 ]
  %2025 = shl i32 %2024, 1
  br label %Handler_0x1a30.exit5.i66

2026:                                             ; preds = %Handler_0x1a30.exit4.i65
  %2027 = and i32 %2000, 15
  %2028 = trunc nuw nsw i32 %2027 to i8
  switch i8 %2028, label %2031 [
    i8 0, label %Handler_0x1a30.exit5.i66
    i8 1, label %2029
  ]

2029:                                             ; preds = %2026
  %2030 = lshr i32 %1771, 1
  br label %Handler_0x1a30.exit5.i66

2031:                                             ; preds = %2026
  %2032 = add nsw i32 %2027, -1
  %2033 = zext nneg i32 %2032 to i64
  %2034 = lshr i64 %2001, %2033
  %2035 = lshr i64 %2034, 1
  %2036 = trunc nuw nsw i64 %2035 to i32
  br label %Handler_0x1a30.exit5.i66

2037:                                             ; preds = %Handler_0x1a30.exit4.i65
  unreachable

Handler_0x1a30.exit5.i66:                         ; preds = %2031, %2029, %2026, %2023, %2015, %2012, %2010, %2008, %2006, %2004, %2002
  %2038 = phi i32 [ %2030, %2029 ], [ %2003, %2002 ], [ %2005, %2004 ], [ %2007, %2006 ], [ %2009, %2008 ], [ %2011, %2010 ], [ %2014, %2012 ], [ %1771, %2015 ], [ %2025, %2023 ], [ %1771, %2026 ], [ %2036, %2031 ]
  store i32 %2038, ptr %134, align 1, !alias.scope !3555
  store i32 %443, ptr %73, align 1, !alias.scope !3558
  store i32 2, ptr %192, align 1, !alias.scope !3561
  switch i64 %1173, label %2074 [
    i64 0, label %2039
    i64 1, label %2041
    i64 2, label %2043
    i64 3, label %2045
    i64 4, label %2047
    i64 5, label %2049
    i64 6, label %2052
    i64 7, label %2063
  ]

2039:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2040 = add i32 %1808, %865
  br label %Handler_0x1a30.exit6.i67

2041:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2042 = sub i32 %1808, %865
  br label %Handler_0x1a30.exit6.i67

2043:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2044 = and i32 %1808, %865
  br label %Handler_0x1a30.exit6.i67

2045:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2046 = or i32 %1808, %865
  br label %Handler_0x1a30.exit6.i67

2047:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2048 = xor i32 %1808, %865
  br label %Handler_0x1a30.exit6.i67

2049:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2050 = and i32 %1808, 65535
  %2051 = xor i32 %2050, 65535
  br label %Handler_0x1a30.exit6.i67

2052:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2053 = and i32 %865, 15
  %2054 = trunc nuw nsw i32 %2053 to i8
  switch i8 %2054, label %2055 [
    i8 0, label %Handler_0x1a30.exit6.i67
    i8 1, label %2060
  ]

2055:                                             ; preds = %2052
  %2056 = add nsw i32 %2053, -1
  %2057 = zext nneg i32 %2056 to i64
  %2058 = shl nuw nsw i64 %1955, %2057
  %2059 = trunc i64 %2058 to i32
  br label %2060

2060:                                             ; preds = %2055, %2052
  %2061 = phi i32 [ %2059, %2055 ], [ %1808, %2052 ]
  %2062 = shl i32 %2061, 1
  br label %Handler_0x1a30.exit6.i67

2063:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2064 = and i32 %865, 15
  %2065 = trunc nuw nsw i32 %2064 to i8
  switch i8 %2065, label %2068 [
    i8 0, label %Handler_0x1a30.exit6.i67
    i8 1, label %2066
  ]

2066:                                             ; preds = %2063
  %2067 = lshr i32 %1808, 1
  br label %Handler_0x1a30.exit6.i67

2068:                                             ; preds = %2063
  %2069 = add nsw i32 %2064, -1
  %2070 = zext nneg i32 %2069 to i64
  %2071 = lshr i64 %1955, %2070
  %2072 = lshr i64 %2071, 1
  %2073 = trunc nuw nsw i64 %2072 to i32
  br label %Handler_0x1a30.exit6.i67

2074:                                             ; preds = %Handler_0x1a30.exit5.i66
  unreachable

Handler_0x1a30.exit6.i67:                         ; preds = %2068, %2066, %2063, %2060, %2052, %2049, %2047, %2045, %2043, %2041, %2039
  %2075 = phi i32 [ %2067, %2066 ], [ %2040, %2039 ], [ %2042, %2041 ], [ %2044, %2043 ], [ %2046, %2045 ], [ %2048, %2047 ], [ %2051, %2049 ], [ %1808, %2052 ], [ %2062, %2060 ], [ %1808, %2063 ], [ %2073, %2068 ]
  store i32 %2075, ptr %391, align 1, !alias.scope !3564
  store i32 %550, ptr %393, align 1, !alias.scope !3567
  %2076 = load i64, ptr %402, align 1, !alias.scope !3570
  %2077 = load i32, ptr %403, align 1, !alias.scope !3573
  %2078 = trunc i32 %2077 to i16
  %2079 = getelementptr inbounds nuw i8, ptr %4, i64 %2076
  store i16 %2078, ptr %2079, align 1, !alias.scope !3576
  %2080 = load i32, ptr %174, align 1, !alias.scope !3579
  %2081 = icmp ult i32 %2080, %1212
  br i1 %2081, label %__block_stub_0.3.exit, label %inst_0x1dba.i7.i68

inst_0x1dba.i7.i68:                               ; preds = %Handler_0x1a30.exit6.i67
  tail call void @exit(i32 1) #15, !noalias !3582
  unreachable

__block_stub_0.3.exit:                            ; preds = %Handler_0x1a30.exit6.i67
  %2082 = load i64, ptr %66, align 1, !alias.scope !3585
  %2083 = load i32, ptr %413, align 1, !alias.scope !3588
  %2084 = trunc i32 %2083 to i16
  %2085 = getelementptr inbounds nuw i8, ptr %4, i64 %2082
  store i16 %2084, ptr %2085, align 1, !alias.scope !3591
  store i16 2, ptr %0, align 2, !alias.scope !2745
  store i16 7, ptr %1, align 2, !alias.scope !2745
  store i16 15, ptr %2, align 2, !alias.scope !2745
  store i16 4, ptr %3, align 2, !alias.scope !2745
  store i16 15, ptr %4, align 2, !alias.scope !2745
  %2086 = load i16, ptr %1166, align 1, !alias.scope !3594
  %2087 = zext i16 %2086 to i32
  store i32 %2087, ptr %10, align 1, !alias.scope !3597
  store i32 4, ptr %11, align 1, !alias.scope !3600
  %2088 = zext i32 %1957 to i64
  switch i64 %1173, label %2111 [
    i64 0, label %2112
    i64 1, label %2121
    i64 2, label %2130
    i64 3, label %2139
    i64 4, label %2148
    i64 5, label %2157
    i64 6, label %2089
    i64 7, label %2100
  ]

2089:                                             ; preds = %__block_stub_0.3.exit
  %2090 = and i32 %1169, 15
  %2091 = trunc nuw nsw i32 %2090 to i8
  switch i8 %2091, label %2092 [
    i8 0, label %2168
    i8 1, label %2097
  ]

2092:                                             ; preds = %2089
  %2093 = add nsw i32 %2090, -1
  %2094 = zext nneg i32 %2093 to i64
  %2095 = shl nuw nsw i64 %2088, %2094
  %2096 = trunc i64 %2095 to i32
  br label %2097

2097:                                             ; preds = %2092, %2089
  %2098 = phi i32 [ %2096, %2092 ], [ %1957, %2089 ]
  %2099 = shl i32 %2098, 1
  br label %2168

2100:                                             ; preds = %__block_stub_0.3.exit
  %2101 = and i32 %1169, 15
  %2102 = trunc nuw nsw i32 %2101 to i8
  switch i8 %2102, label %2105 [
    i8 0, label %2187
    i8 1, label %2103
  ]

2103:                                             ; preds = %2100
  %2104 = lshr i32 %1957, 1
  br label %2187

2105:                                             ; preds = %2100
  %2106 = add nsw i32 %2101, -1
  %2107 = zext nneg i32 %2106 to i64
  %2108 = lshr i64 %2088, %2107
  %2109 = lshr i64 %2108, 1
  %2110 = trunc nuw nsw i64 %2109 to i32
  br label %2187

2111:                                             ; preds = %__block_stub_0.3.exit
  unreachable

2112:                                             ; preds = %__block_stub_0.3.exit
  %2113 = add i32 %1957, %1169
  store i32 %2113, ptr %14, align 1, !alias.scope !3603
  store i32 %447, ptr %58, align 1, !alias.scope !3606
  %2114 = load i64, ptr %66, align 1, !alias.scope !3609
  %2115 = load i32, ptr %68, align 1, !alias.scope !3612
  %2116 = trunc i32 %2115 to i16
  %2117 = getelementptr inbounds nuw i8, ptr %4, i64 %2114
  store i16 %2116, ptr %2117, align 1, !alias.scope !3615
  store i32 0, ptr %72, align 1, !alias.scope !3618
  %2118 = load i16, ptr %414, align 1, !alias.scope !3621
  %2119 = zext i16 %2118 to i32
  store i32 %2119, ptr %127, align 1, !alias.scope !3624
  store i32 15, ptr %128, align 1, !alias.scope !3627
  store i32 %1028, ptr %129, align 1, !alias.scope !3630
  %2120 = add i32 %2038, %1029
  br label %Handler_0x1a30.exit1.i73

2121:                                             ; preds = %__block_stub_0.3.exit
  %2122 = sub i32 %1957, %1169
  store i32 %2122, ptr %14, align 1, !alias.scope !3603
  store i32 %447, ptr %58, align 1, !alias.scope !3606
  %2123 = load i64, ptr %66, align 1, !alias.scope !3609
  %2124 = load i32, ptr %68, align 1, !alias.scope !3612
  %2125 = trunc i32 %2124 to i16
  %2126 = getelementptr inbounds nuw i8, ptr %4, i64 %2123
  store i16 %2125, ptr %2126, align 1, !alias.scope !3615
  store i32 0, ptr %72, align 1, !alias.scope !3618
  %2127 = load i16, ptr %414, align 1, !alias.scope !3621
  %2128 = zext i16 %2127 to i32
  store i32 %2128, ptr %127, align 1, !alias.scope !3624
  store i32 15, ptr %128, align 1, !alias.scope !3627
  store i32 %1028, ptr %129, align 1, !alias.scope !3630
  %2129 = sub i32 %2038, %1029
  br label %Handler_0x1a30.exit1.i73

2130:                                             ; preds = %__block_stub_0.3.exit
  %2131 = and i32 %1957, %1169
  store i32 %2131, ptr %14, align 1, !alias.scope !3603
  store i32 %447, ptr %58, align 1, !alias.scope !3606
  %2132 = load i64, ptr %66, align 1, !alias.scope !3609
  %2133 = load i32, ptr %68, align 1, !alias.scope !3612
  %2134 = trunc i32 %2133 to i16
  %2135 = getelementptr inbounds nuw i8, ptr %4, i64 %2132
  store i16 %2134, ptr %2135, align 1, !alias.scope !3615
  store i32 0, ptr %72, align 1, !alias.scope !3618
  %2136 = load i16, ptr %414, align 1, !alias.scope !3621
  %2137 = zext i16 %2136 to i32
  store i32 %2137, ptr %127, align 1, !alias.scope !3624
  store i32 15, ptr %128, align 1, !alias.scope !3627
  store i32 %1028, ptr %129, align 1, !alias.scope !3630
  %2138 = and i32 %2038, %1029
  br label %Handler_0x1a30.exit1.i73

2139:                                             ; preds = %__block_stub_0.3.exit
  %2140 = or i32 %1957, %1169
  store i32 %2140, ptr %14, align 1, !alias.scope !3603
  store i32 %447, ptr %58, align 1, !alias.scope !3606
  %2141 = load i64, ptr %66, align 1, !alias.scope !3609
  %2142 = load i32, ptr %68, align 1, !alias.scope !3612
  %2143 = trunc i32 %2142 to i16
  %2144 = getelementptr inbounds nuw i8, ptr %4, i64 %2141
  store i16 %2143, ptr %2144, align 1, !alias.scope !3615
  store i32 0, ptr %72, align 1, !alias.scope !3618
  %2145 = load i16, ptr %414, align 1, !alias.scope !3621
  %2146 = zext i16 %2145 to i32
  store i32 %2146, ptr %127, align 1, !alias.scope !3624
  store i32 15, ptr %128, align 1, !alias.scope !3627
  store i32 %1028, ptr %129, align 1, !alias.scope !3630
  %2147 = or i32 %2038, %1029
  br label %Handler_0x1a30.exit1.i73

2148:                                             ; preds = %__block_stub_0.3.exit
  %2149 = xor i32 %1957, %1169
  store i32 %2149, ptr %14, align 1, !alias.scope !3603
  store i32 %447, ptr %58, align 1, !alias.scope !3606
  %2150 = load i64, ptr %66, align 1, !alias.scope !3609
  %2151 = load i32, ptr %68, align 1, !alias.scope !3612
  %2152 = trunc i32 %2151 to i16
  %2153 = getelementptr inbounds nuw i8, ptr %4, i64 %2150
  store i16 %2152, ptr %2153, align 1, !alias.scope !3615
  store i32 0, ptr %72, align 1, !alias.scope !3618
  %2154 = load i16, ptr %414, align 1, !alias.scope !3621
  %2155 = zext i16 %2154 to i32
  store i32 %2155, ptr %127, align 1, !alias.scope !3624
  store i32 15, ptr %128, align 1, !alias.scope !3627
  store i32 %1028, ptr %129, align 1, !alias.scope !3630
  %2156 = xor i32 %2038, %1029
  br label %Handler_0x1a30.exit1.i73

2157:                                             ; preds = %__block_stub_0.3.exit
  %2158 = and i32 %1957, 65535
  %2159 = xor i32 %2158, 65535
  store i32 %2159, ptr %14, align 1, !alias.scope !3603
  store i32 %447, ptr %58, align 1, !alias.scope !3606
  %2160 = load i64, ptr %66, align 1, !alias.scope !3609
  %2161 = load i32, ptr %68, align 1, !alias.scope !3612
  %2162 = trunc i32 %2161 to i16
  %2163 = getelementptr inbounds nuw i8, ptr %4, i64 %2160
  store i16 %2162, ptr %2163, align 1, !alias.scope !3615
  store i32 0, ptr %72, align 1, !alias.scope !3618
  %2164 = load i16, ptr %414, align 1, !alias.scope !3621
  %2165 = zext i16 %2164 to i32
  store i32 %2165, ptr %127, align 1, !alias.scope !3624
  store i32 15, ptr %128, align 1, !alias.scope !3627
  store i32 %1028, ptr %129, align 1, !alias.scope !3630
  %2166 = and i32 %2038, 65535
  %2167 = xor i32 %2166, 65535
  br label %Handler_0x1a30.exit1.i73

2168:                                             ; preds = %2089, %2097
  %2169 = phi i32 [ %1957, %2089 ], [ %2099, %2097 ]
  store i32 %2169, ptr %14, align 1, !alias.scope !3603
  store i32 %447, ptr %58, align 1, !alias.scope !3606
  %2170 = load i64, ptr %66, align 1, !alias.scope !3609
  %2171 = load i32, ptr %68, align 1, !alias.scope !3612
  %2172 = trunc i32 %2171 to i16
  %2173 = getelementptr inbounds nuw i8, ptr %4, i64 %2170
  store i16 %2172, ptr %2173, align 1, !alias.scope !3615
  store i32 0, ptr %72, align 1, !alias.scope !3618
  %2174 = load i16, ptr %414, align 1, !alias.scope !3621
  %2175 = zext i16 %2174 to i32
  store i32 %2175, ptr %127, align 1, !alias.scope !3624
  store i32 15, ptr %128, align 1, !alias.scope !3627
  store i32 %1028, ptr %129, align 1, !alias.scope !3630
  %2176 = and i32 %1029, 15
  %2177 = trunc nuw nsw i32 %2176 to i8
  switch i8 %2177, label %2178 [
    i8 0, label %Handler_0x1a30.exit1.i73
    i8 1, label %2184
  ]

2178:                                             ; preds = %2168
  %2179 = zext i32 %2038 to i64
  %2180 = add nsw i32 %2176, -1
  %2181 = zext nneg i32 %2180 to i64
  %2182 = shl nuw nsw i64 %2179, %2181
  %2183 = trunc i64 %2182 to i32
  br label %2184

2184:                                             ; preds = %2178, %2168
  %2185 = phi i32 [ %2183, %2178 ], [ %2038, %2168 ]
  %2186 = shl i32 %2185, 1
  br label %Handler_0x1a30.exit1.i73

2187:                                             ; preds = %2100, %2103, %2105
  %2188 = phi i32 [ %2110, %2105 ], [ %1957, %2100 ], [ %2104, %2103 ]
  store i32 %2188, ptr %14, align 1, !alias.scope !3603
  store i32 %447, ptr %58, align 1, !alias.scope !3606
  %2189 = load i64, ptr %66, align 1, !alias.scope !3609
  %2190 = load i32, ptr %68, align 1, !alias.scope !3612
  %2191 = trunc i32 %2190 to i16
  %2192 = getelementptr inbounds nuw i8, ptr %4, i64 %2189
  store i16 %2191, ptr %2192, align 1, !alias.scope !3615
  store i32 0, ptr %72, align 1, !alias.scope !3618
  %2193 = load i16, ptr %414, align 1, !alias.scope !3621
  %2194 = zext i16 %2193 to i32
  store i32 %2194, ptr %127, align 1, !alias.scope !3624
  store i32 15, ptr %128, align 1, !alias.scope !3627
  store i32 %1028, ptr %129, align 1, !alias.scope !3630
  %2195 = and i32 %1029, 15
  %2196 = trunc nuw nsw i32 %2195 to i8
  switch i8 %2196, label %2199 [
    i8 0, label %Handler_0x1a30.exit1.i73
    i8 1, label %2197
  ]

2197:                                             ; preds = %2187
  %2198 = lshr i32 %2038, 1
  br label %Handler_0x1a30.exit1.i73

2199:                                             ; preds = %2187
  %2200 = zext i32 %2038 to i64
  %2201 = add nsw i32 %2195, -1
  %2202 = zext nneg i32 %2201 to i64
  %2203 = lshr i64 %2200, %2202
  %2204 = lshr i64 %2203, 1
  %2205 = trunc nuw nsw i64 %2204 to i32
  br label %Handler_0x1a30.exit1.i73

Handler_0x1a30.exit1.i73:                         ; preds = %2199, %2197, %2187, %2184, %2168, %2157, %2148, %2139, %2130, %2121, %2112
  %2206 = phi i32 [ %2194, %2197 ], [ %2119, %2112 ], [ %2128, %2121 ], [ %2137, %2130 ], [ %2146, %2139 ], [ %2155, %2148 ], [ %2165, %2157 ], [ %2175, %2168 ], [ %2175, %2184 ], [ %2194, %2187 ], [ %2194, %2199 ]
  %2207 = phi i32 [ %2188, %2197 ], [ %2113, %2112 ], [ %2122, %2121 ], [ %2131, %2130 ], [ %2140, %2139 ], [ %2149, %2148 ], [ %2159, %2157 ], [ %2169, %2168 ], [ %2169, %2184 ], [ %2188, %2187 ], [ %2188, %2199 ]
  %2208 = phi i32 [ %2198, %2197 ], [ %2120, %2112 ], [ %2129, %2121 ], [ %2138, %2130 ], [ %2147, %2139 ], [ %2156, %2148 ], [ %2167, %2157 ], [ %2038, %2168 ], [ %2186, %2184 ], [ %2038, %2187 ], [ %2205, %2199 ]
  store i32 %2208, ptr %134, align 1, !alias.scope !3633
  store i32 %443, ptr %73, align 1, !alias.scope !3636
  %2209 = load i32, ptr %178, align 1, !alias.scope !3639
  %2210 = icmp ult i32 %2080, %2209
  br i1 %2210, label %__block_stub_0.20.exit, label %inst_0x1dba.i2.i74

inst_0x1dba.i2.i74:                               ; preds = %Handler_0x1a30.exit1.i73
  tail call void @exit(i32 1) #15
  unreachable

__block_stub_0.20.exit:                           ; preds = %Handler_0x1a30.exit1.i73
  %2211 = zext nneg i32 %1956 to i64
  %2212 = load i64, ptr %185, align 1, !alias.scope !3642
  %2213 = getelementptr i8, ptr %4, i64 %2212
  %2214 = getelementptr i8, ptr %2213, i64 %2211
  %2215 = load i8, ptr %2214, align 1, !alias.scope !3645
  %2216 = zext i8 %2215 to i32
  store i32 %2216, ptr %191, align 1, !alias.scope !3648
  %2217 = load i32, ptr %326, align 1, !alias.scope !3651
  %2218 = and i32 %2217, 255
  %2219 = load i16, ptr %329, align 1, !alias.scope !3654
  %2220 = icmp eq i16 %2219, 0
  %2221 = zext i1 %2220 to i8
  store i8 %2221, ptr %333, align 1, !alias.scope !3657
  %2222 = load i32, ptr %329, align 1, !alias.scope !3660
  %2223 = lshr i32 %2222, 15
  %2224 = trunc i32 %2223 to i8
  %2225 = and i8 %2224, 1
  store i8 %2225, ptr %338, align 1, !alias.scope !3663
  store i32 %2218, ptr %326, align 1, !alias.scope !3666
  %2226 = load i32, ptr %339, align 1, !alias.scope !3669
  %2227 = trunc i32 %2226 to i16
  store i16 %2227, ptr %415, align 1, !alias.scope !3672
  %2228 = load i16, ptr %1166, align 1, !alias.scope !3675
  %2229 = zext i16 %2228 to i32
  store i32 %2229, ptr %10, align 1, !alias.scope !3678
  %2230 = zext i32 %2207 to i64
  switch i64 %1173, label %2267 [
    i64 0, label %2268
    i64 1, label %2278
    i64 2, label %2288
    i64 3, label %2297
    i64 4, label %2306
    i64 5, label %2314
    i64 6, label %2231
    i64 7, label %2249
  ]

2231:                                             ; preds = %__block_stub_0.20.exit
  %2232 = and i32 %1169, 15
  %2233 = trunc nuw nsw i32 %2232 to i8
  switch i8 %2233, label %2323 [
    i8 0, label %.thread
    i8 1, label %.thread165
  ]

.thread165:                                       ; preds = %2231
  %2234 = shl i32 %2207, 1
  %2235 = load i64, ptr %66, align 1, !alias.scope !3681
  %2236 = load i32, ptr %68, align 1, !alias.scope !3684
  %2237 = trunc i32 %2236 to i16
  %2238 = getelementptr inbounds nuw i8, ptr %4, i64 %2235
  store i16 %2237, ptr %2238, align 1, !alias.scope !3687
  store i32 %443, ptr %73, align 1, !alias.scope !3690
  %2239 = load i32, ptr %76, align 1, !alias.scope !3693
  store i16 3, ptr %0, align 2, !alias.scope !2745
  store i16 8, ptr %1, align 2, !alias.scope !2745
  store i16 21, ptr %4, align 2, !alias.scope !2745
  %2240 = load i16, ptr %1166, align 1, !alias.scope !3696
  %2241 = zext i16 %2240 to i32
  store i32 %2241, ptr %10, align 1, !alias.scope !3699
  br label %2337

.thread:                                          ; preds = %2231
  %2242 = load i64, ptr %66, align 1, !alias.scope !3681
  %2243 = load i32, ptr %68, align 1, !alias.scope !3684
  %2244 = trunc i32 %2243 to i16
  %2245 = getelementptr inbounds nuw i8, ptr %4, i64 %2242
  store i16 %2244, ptr %2245, align 1, !alias.scope !3687
  store i32 %443, ptr %73, align 1, !alias.scope !3690
  %2246 = load i32, ptr %76, align 1, !alias.scope !3693
  store i16 3, ptr %0, align 2, !alias.scope !2745
  store i16 8, ptr %1, align 2, !alias.scope !2745
  store i16 21, ptr %4, align 2, !alias.scope !2745
  %2247 = load i16, ptr %1166, align 1, !alias.scope !3696
  %2248 = zext i16 %2247 to i32
  store i32 %2248, ptr %10, align 1, !alias.scope !3699
  br label %Handler_0x1d90.exit.i81

2249:                                             ; preds = %__block_stub_0.20.exit
  %2250 = and i32 %1169, 15
  %2251 = trunc nuw nsw i32 %2250 to i8
  switch i8 %2251, label %2341 [
    i8 0, label %.thread166
    i8 1, label %.thread168
  ]

.thread166:                                       ; preds = %2249
  %2252 = load i64, ptr %66, align 1, !alias.scope !3681
  %2253 = load i32, ptr %68, align 1, !alias.scope !3684
  %2254 = trunc i32 %2253 to i16
  %2255 = getelementptr inbounds nuw i8, ptr %4, i64 %2252
  store i16 %2254, ptr %2255, align 1, !alias.scope !3687
  store i32 %443, ptr %73, align 1, !alias.scope !3690
  %2256 = load i32, ptr %76, align 1, !alias.scope !3693
  store i16 3, ptr %0, align 2, !alias.scope !2745
  store i16 8, ptr %1, align 2, !alias.scope !2745
  store i16 21, ptr %4, align 2, !alias.scope !2745
  %2257 = load i16, ptr %1166, align 1, !alias.scope !3696
  %2258 = zext i16 %2257 to i32
  store i32 %2258, ptr %10, align 1, !alias.scope !3699
  br label %Handler_0x1d90.exit.i81

.thread168:                                       ; preds = %2249
  %2259 = lshr i32 %2207, 2
  %2260 = load i64, ptr %66, align 1, !alias.scope !3681
  %2261 = load i32, ptr %68, align 1, !alias.scope !3684
  %2262 = trunc i32 %2261 to i16
  %2263 = getelementptr inbounds nuw i8, ptr %4, i64 %2260
  store i16 %2262, ptr %2263, align 1, !alias.scope !3687
  store i32 %443, ptr %73, align 1, !alias.scope !3690
  %2264 = load i32, ptr %76, align 1, !alias.scope !3693
  store i16 3, ptr %0, align 2, !alias.scope !2745
  store i16 8, ptr %1, align 2, !alias.scope !2745
  store i16 21, ptr %4, align 2, !alias.scope !2745
  %2265 = load i16, ptr %1166, align 1, !alias.scope !3696
  %2266 = zext i16 %2265 to i32
  store i32 %2266, ptr %10, align 1, !alias.scope !3699
  br label %Handler_0x1d90.exit.i81

2267:                                             ; preds = %__block_stub_0.20.exit
  unreachable

2268:                                             ; preds = %__block_stub_0.20.exit
  %2269 = load i64, ptr %66, align 1, !alias.scope !3681
  %2270 = load i32, ptr %68, align 1, !alias.scope !3684
  %2271 = trunc i32 %2270 to i16
  %2272 = getelementptr inbounds nuw i8, ptr %4, i64 %2269
  store i16 %2271, ptr %2272, align 1, !alias.scope !3687
  %2273 = load i32, ptr %76, align 1, !alias.scope !3693
  store i16 21, ptr %4, align 2, !alias.scope !2745
  %2274 = load i16, ptr %1166, align 1, !alias.scope !3696
  %2275 = zext i16 %2274 to i32
  store i32 %2275, ptr %10, align 1, !alias.scope !3699
  %2276 = shl i32 %1169, 1
  %2277 = add i32 %2207, %2276
  br label %Handler_0x1d90.exit.i81

2278:                                             ; preds = %__block_stub_0.20.exit
  %2279 = load i64, ptr %66, align 1, !alias.scope !3681
  %2280 = load i32, ptr %68, align 1, !alias.scope !3684
  %2281 = trunc i32 %2280 to i16
  %2282 = getelementptr inbounds nuw i8, ptr %4, i64 %2279
  store i16 %2281, ptr %2282, align 1, !alias.scope !3687
  store i32 %443, ptr %73, align 1, !alias.scope !3690
  %2283 = load i32, ptr %76, align 1, !alias.scope !3693
  store i16 3, ptr %0, align 2, !alias.scope !2745
  store i16 8, ptr %1, align 2, !alias.scope !2745
  store i16 21, ptr %4, align 2, !alias.scope !2745
  %2284 = load i16, ptr %1166, align 1, !alias.scope !3696
  %2285 = zext i16 %2284 to i32
  store i32 %2285, ptr %10, align 1, !alias.scope !3699
  %2286 = shl i32 %1169, 1
  %2287 = sub i32 %2207, %2286
  br label %Handler_0x1d90.exit.i81

2288:                                             ; preds = %__block_stub_0.20.exit
  %2289 = and i32 %2207, %1169
  %2290 = load i64, ptr %66, align 1, !alias.scope !3681
  %2291 = load i32, ptr %68, align 1, !alias.scope !3684
  %2292 = trunc i32 %2291 to i16
  %2293 = getelementptr inbounds nuw i8, ptr %4, i64 %2290
  store i16 %2292, ptr %2293, align 1, !alias.scope !3687
  store i32 %443, ptr %73, align 1, !alias.scope !3690
  %2294 = load i32, ptr %76, align 1, !alias.scope !3693
  store i16 3, ptr %0, align 2, !alias.scope !2745
  store i16 8, ptr %1, align 2, !alias.scope !2745
  store i16 21, ptr %4, align 2, !alias.scope !2745
  %2295 = load i16, ptr %1166, align 1, !alias.scope !3696
  %2296 = zext i16 %2295 to i32
  store i32 %2296, ptr %10, align 1, !alias.scope !3699
  br label %Handler_0x1d90.exit.i81

2297:                                             ; preds = %__block_stub_0.20.exit
  %2298 = or i32 %2207, %1169
  %2299 = load i64, ptr %66, align 1, !alias.scope !3681
  %2300 = load i32, ptr %68, align 1, !alias.scope !3684
  %2301 = trunc i32 %2300 to i16
  %2302 = getelementptr inbounds nuw i8, ptr %4, i64 %2299
  store i16 %2301, ptr %2302, align 1, !alias.scope !3687
  store i32 %443, ptr %73, align 1, !alias.scope !3690
  %2303 = load i32, ptr %76, align 1, !alias.scope !3693
  store i16 3, ptr %0, align 2, !alias.scope !2745
  store i16 8, ptr %1, align 2, !alias.scope !2745
  store i16 21, ptr %4, align 2, !alias.scope !2745
  %2304 = load i16, ptr %1166, align 1, !alias.scope !3696
  %2305 = zext i16 %2304 to i32
  store i32 %2305, ptr %10, align 1, !alias.scope !3699
  br label %Handler_0x1d90.exit.i81

2306:                                             ; preds = %__block_stub_0.20.exit
  %2307 = load i64, ptr %66, align 1, !alias.scope !3681
  %2308 = load i32, ptr %68, align 1, !alias.scope !3684
  %2309 = trunc i32 %2308 to i16
  %2310 = getelementptr inbounds nuw i8, ptr %4, i64 %2307
  store i16 %2309, ptr %2310, align 1, !alias.scope !3687
  store i32 %443, ptr %73, align 1, !alias.scope !3690
  %2311 = load i32, ptr %76, align 1, !alias.scope !3693
  store i16 3, ptr %0, align 2, !alias.scope !2745
  store i16 8, ptr %1, align 2, !alias.scope !2745
  store i16 21, ptr %4, align 2, !alias.scope !2745
  %2312 = load i16, ptr %1166, align 1, !alias.scope !3696
  %2313 = zext i16 %2312 to i32
  store i32 %2313, ptr %10, align 1, !alias.scope !3699
  br label %Handler_0x1d90.exit.i81

2314:                                             ; preds = %__block_stub_0.20.exit
  %2315 = and i32 %2207, 65535
  %2316 = load i64, ptr %66, align 1, !alias.scope !3681
  %2317 = load i32, ptr %68, align 1, !alias.scope !3684
  %2318 = trunc i32 %2317 to i16
  %2319 = getelementptr inbounds nuw i8, ptr %4, i64 %2316
  store i16 %2318, ptr %2319, align 1, !alias.scope !3687
  store i32 %443, ptr %73, align 1, !alias.scope !3690
  %2320 = load i32, ptr %76, align 1, !alias.scope !3693
  store i16 3, ptr %0, align 2, !alias.scope !2745
  store i16 8, ptr %1, align 2, !alias.scope !2745
  store i16 21, ptr %4, align 2, !alias.scope !2745
  %2321 = load i16, ptr %1166, align 1, !alias.scope !3696
  %2322 = zext i16 %2321 to i32
  store i32 %2322, ptr %10, align 1, !alias.scope !3699
  br label %Handler_0x1d90.exit.i81

2323:                                             ; preds = %2231
  %2324 = add nsw i32 %2232, -1
  %2325 = zext nneg i32 %2324 to i64
  %2326 = shl nuw nsw i64 %2230, %2325
  %2327 = shl nuw i64 %2326, 1
  %2328 = load i64, ptr %66, align 1, !alias.scope !3681
  %2329 = load i32, ptr %68, align 1, !alias.scope !3684
  %2330 = trunc i32 %2329 to i16
  %2331 = getelementptr inbounds nuw i8, ptr %4, i64 %2328
  store i16 %2330, ptr %2331, align 1, !alias.scope !3687
  store i32 %443, ptr %73, align 1, !alias.scope !3690
  %2332 = load i32, ptr %76, align 1, !alias.scope !3693
  store i16 3, ptr %0, align 2, !alias.scope !2745
  store i16 8, ptr %1, align 2, !alias.scope !2745
  store i16 21, ptr %4, align 2, !alias.scope !2745
  %2333 = load i16, ptr %1166, align 1, !alias.scope !3696
  %2334 = zext i16 %2333 to i32
  store i32 %2334, ptr %10, align 1, !alias.scope !3699
  %2335 = shl i64 %2327, %2325
  %2336 = trunc i64 %2335 to i32
  br label %2337

2337:                                             ; preds = %.thread165, %2323
  %2338 = phi i32 [ %2332, %2323 ], [ %2239, %.thread165 ]
  %2339 = phi i32 [ %2336, %2323 ], [ %2234, %.thread165 ]
  %2340 = shl i32 %2339, 1
  br label %Handler_0x1d90.exit.i81

2341:                                             ; preds = %2249
  %2342 = add nsw i32 %2250, -1
  %2343 = zext nneg i32 %2342 to i64
  %2344 = lshr i64 %2230, %2343
  %2345 = lshr i64 %2344, 1
  %2346 = load i64, ptr %66, align 1, !alias.scope !3681
  %2347 = load i32, ptr %68, align 1, !alias.scope !3684
  %2348 = trunc i32 %2347 to i16
  %2349 = getelementptr inbounds nuw i8, ptr %4, i64 %2346
  store i16 %2348, ptr %2349, align 1, !alias.scope !3687
  store i32 %443, ptr %73, align 1, !alias.scope !3690
  %2350 = load i32, ptr %76, align 1, !alias.scope !3693
  store i16 3, ptr %0, align 2, !alias.scope !2745
  store i16 8, ptr %1, align 2, !alias.scope !2745
  store i16 21, ptr %4, align 2, !alias.scope !2745
  %2351 = load i16, ptr %1166, align 1, !alias.scope !3696
  %2352 = zext i16 %2351 to i32
  store i32 %2352, ptr %10, align 1, !alias.scope !3699
  %2353 = lshr i64 %2345, %2343
  %2354 = lshr i64 %2353, 1
  %2355 = trunc nuw nsw i64 %2354 to i32
  br label %Handler_0x1d90.exit.i81

Handler_0x1d90.exit.i81:                          ; preds = %.thread166, %.thread, %2268, %2278, %2288, %2297, %2306, %2314, %2337, %.thread168, %2341
  %2356 = phi i32 [ %2264, %.thread168 ], [ %2273, %2268 ], [ %2283, %2278 ], [ %2294, %2288 ], [ %2303, %2297 ], [ %2311, %2306 ], [ %2320, %2314 ], [ %2256, %.thread166 ], [ %2338, %2337 ], [ %2246, %.thread ], [ %2350, %2341 ]
  %2357 = phi i32 [ %2259, %.thread168 ], [ %2277, %2268 ], [ %2287, %2278 ], [ %2289, %2288 ], [ %2298, %2297 ], [ %2207, %2306 ], [ %2315, %2314 ], [ %2207, %.thread166 ], [ %2340, %2337 ], [ %2207, %.thread ], [ %2355, %2341 ]
  %2358 = trunc i32 %2356 to i16
  %2359 = load i64, ptr %66, align 1, !alias.scope !3702
  %2360 = load i32, ptr %68, align 1, !alias.scope !3705
  %2361 = trunc i32 %2360 to i16
  %2362 = getelementptr inbounds nuw i8, ptr %4, i64 %2359
  store i16 %2361, ptr %2362, align 1, !alias.scope !3708
  %2363 = load i16, ptr %417, align 1, !alias.scope !3711
  %2364 = zext i16 %2363 to i32
  %2365 = load i32, ptr %132, align 1, !alias.scope !3714
  %2366 = zext i32 %2208 to i64
  %2367 = load i64, ptr %418, align 1, !alias.scope !3717
  %2368 = add i64 %2367, -6368
  %2369 = tail call i64 @llvm.fshl.i64(i64 %2368, i64 %2368, i64 60)
  switch i64 %2369, label %2405 [
    i64 0, label %2370
    i64 1, label %2372
    i64 2, label %2374
    i64 3, label %2376
    i64 4, label %2378
    i64 5, label %2380
    i64 6, label %2383
    i64 7, label %2394
  ]

2370:                                             ; preds = %Handler_0x1d90.exit.i81
  %2371 = add i32 %2365, %2208
  br label %__block_stub_0.18.exit

2372:                                             ; preds = %Handler_0x1d90.exit.i81
  %2373 = sub i32 %2208, %2365
  br label %__block_stub_0.18.exit

2374:                                             ; preds = %Handler_0x1d90.exit.i81
  %2375 = and i32 %2365, %2208
  br label %__block_stub_0.18.exit

2376:                                             ; preds = %Handler_0x1d90.exit.i81
  %2377 = or i32 %2365, %2208
  br label %__block_stub_0.18.exit

2378:                                             ; preds = %Handler_0x1d90.exit.i81
  %2379 = xor i32 %2365, %2208
  br label %__block_stub_0.18.exit

2380:                                             ; preds = %Handler_0x1d90.exit.i81
  %2381 = and i32 %2208, 65535
  %2382 = xor i32 %2381, 65535
  br label %__block_stub_0.18.exit

2383:                                             ; preds = %Handler_0x1d90.exit.i81
  %2384 = and i32 %2365, 15
  %2385 = trunc nuw nsw i32 %2384 to i8
  switch i8 %2385, label %2386 [
    i8 0, label %__block_stub_0.18.exit
    i8 1, label %2391
  ]

2386:                                             ; preds = %2383
  %2387 = add nsw i32 %2384, -1
  %2388 = zext nneg i32 %2387 to i64
  %2389 = shl nuw nsw i64 %2366, %2388
  %2390 = trunc i64 %2389 to i32
  br label %2391

2391:                                             ; preds = %2386, %2383
  %2392 = phi i32 [ %2390, %2386 ], [ %2208, %2383 ]
  %2393 = shl i32 %2392, 1
  br label %__block_stub_0.18.exit

2394:                                             ; preds = %Handler_0x1d90.exit.i81
  %2395 = and i32 %2365, 15
  %2396 = trunc nuw nsw i32 %2395 to i8
  switch i8 %2396, label %2399 [
    i8 0, label %__block_stub_0.18.exit
    i8 1, label %2397
  ]

2397:                                             ; preds = %2394
  %2398 = lshr i32 %2208, 1
  br label %__block_stub_0.18.exit

2399:                                             ; preds = %2394
  %2400 = add nsw i32 %2395, -1
  %2401 = zext nneg i32 %2400 to i64
  %2402 = lshr i64 %2366, %2401
  %2403 = lshr i64 %2402, 1
  %2404 = trunc nuw nsw i64 %2403 to i32
  br label %__block_stub_0.18.exit

2405:                                             ; preds = %Handler_0x1d90.exit.i81
  unreachable

__block_stub_0.18.exit:                           ; preds = %2370, %2372, %2374, %2376, %2378, %2380, %2383, %2391, %2394, %2397, %2399
  %2406 = phi i32 [ %2398, %2397 ], [ %2371, %2370 ], [ %2373, %2372 ], [ %2375, %2374 ], [ %2377, %2376 ], [ %2379, %2378 ], [ %2382, %2380 ], [ %2208, %2383 ], [ %2393, %2391 ], [ %2208, %2394 ], [ %2404, %2399 ]
  %2407 = load i32, ptr %407, align 1
  %2408 = lshr i32 %2407, 15
  %2409 = trunc i32 %2408 to i8
  %2410 = and i8 %2409, 1
  %2411 = lshr i32 %2407, 16
  %2412 = trunc i32 %2411 to i8
  %2413 = and i8 %2412, 1
  store i16 %2358, ptr %416, align 1, !alias.scope !3720
  %2414 = load i16, ptr %1166, align 1, !alias.scope !3723
  %2415 = zext i16 %2414 to i32
  store i32 %2415, ptr %10, align 1, !alias.scope !3726
  %2416 = zext i32 %2357 to i64
  switch i64 %1173, label %2452 [
    i64 0, label %2417
    i64 1, label %2419
    i64 2, label %2421
    i64 3, label %2423
    i64 4, label %2425
    i64 5, label %2427
    i64 6, label %2430
    i64 7, label %2441
  ]

2417:                                             ; preds = %__block_stub_0.18.exit
  %2418 = add i32 %2357, %1169
  br label %Handler_0x1d90.exit.i85

2419:                                             ; preds = %__block_stub_0.18.exit
  %2420 = sub i32 %2357, %1169
  br label %Handler_0x1d90.exit.i85

2421:                                             ; preds = %__block_stub_0.18.exit
  %2422 = and i32 %2357, %1169
  br label %Handler_0x1d90.exit.i85

2423:                                             ; preds = %__block_stub_0.18.exit
  %2424 = or i32 %2357, %1169
  br label %Handler_0x1d90.exit.i85

2425:                                             ; preds = %__block_stub_0.18.exit
  %2426 = xor i32 %2357, %1169
  br label %Handler_0x1d90.exit.i85

2427:                                             ; preds = %__block_stub_0.18.exit
  %2428 = and i32 %2357, 65535
  %2429 = xor i32 %2428, 65535
  br label %Handler_0x1d90.exit.i85

2430:                                             ; preds = %__block_stub_0.18.exit
  %2431 = and i32 %1169, 15
  %2432 = trunc nuw nsw i32 %2431 to i8
  switch i8 %2432, label %2433 [
    i8 0, label %Handler_0x1d90.exit.i85
    i8 1, label %2438
  ]

2433:                                             ; preds = %2430
  %2434 = add nsw i32 %2431, -1
  %2435 = zext nneg i32 %2434 to i64
  %2436 = shl nuw nsw i64 %2416, %2435
  %2437 = trunc i64 %2436 to i32
  br label %2438

2438:                                             ; preds = %2433, %2430
  %2439 = phi i32 [ %2437, %2433 ], [ %2357, %2430 ]
  %2440 = shl i32 %2439, 1
  br label %Handler_0x1d90.exit.i85

2441:                                             ; preds = %__block_stub_0.18.exit
  %2442 = and i32 %1169, 15
  %2443 = trunc nuw nsw i32 %2442 to i8
  switch i8 %2443, label %2446 [
    i8 0, label %Handler_0x1d90.exit.i85
    i8 1, label %2444
  ]

2444:                                             ; preds = %2441
  %2445 = lshr i32 %2357, 1
  br label %Handler_0x1d90.exit.i85

2446:                                             ; preds = %2441
  %2447 = add nsw i32 %2442, -1
  %2448 = zext nneg i32 %2447 to i64
  %2449 = lshr i64 %2416, %2448
  %2450 = lshr i64 %2449, 1
  %2451 = trunc nuw nsw i64 %2450 to i32
  br label %Handler_0x1d90.exit.i85

2452:                                             ; preds = %__block_stub_0.18.exit
  unreachable

Handler_0x1d90.exit.i85:                          ; preds = %2417, %2419, %2421, %2423, %2425, %2427, %2430, %2438, %2441, %2444, %2446
  %2453 = phi i32 [ %2445, %2444 ], [ %2418, %2417 ], [ %2420, %2419 ], [ %2422, %2421 ], [ %2424, %2423 ], [ %2426, %2425 ], [ %2429, %2427 ], [ %2357, %2430 ], [ %2440, %2438 ], [ %2357, %2441 ], [ %2451, %2446 ]
  store i32 %2453, ptr %14, align 1, !alias.scope !3729
  store i32 %447, ptr %58, align 1, !alias.scope !3732
  %2454 = load i64, ptr %66, align 1, !alias.scope !3735
  %2455 = load i32, ptr %68, align 1, !alias.scope !3738
  %2456 = trunc i32 %2455 to i16
  %2457 = getelementptr inbounds nuw i8, ptr %4, i64 %2454
  store i16 %2456, ptr %2457, align 1, !alias.scope !3741
  store i32 0, ptr %72, align 1, !alias.scope !3744
  %2458 = load i16, ptr %419, align 1, !alias.scope !3747
  %2459 = zext i16 %2458 to i32
  store i32 %2459, ptr %127, align 1, !alias.scope !3750
  store i32 0, ptr %128, align 1, !alias.scope !3753
  store i32 %2364, ptr %409, align 1, !alias.scope !3756
  store i32 %1028, ptr %129, align 1, !alias.scope !3759
  %2460 = zext i32 %2406 to i64
  %2461 = load i64, ptr %410, align 1, !alias.scope !3762
  %2462 = add i64 %2461, -6368
  %2463 = tail call i64 @llvm.fshl.i64(i64 %2462, i64 %2462, i64 60)
  switch i64 %2463, label %2499 [
    i64 0, label %2464
    i64 1, label %2466
    i64 2, label %2468
    i64 3, label %2470
    i64 4, label %2472
    i64 5, label %2474
    i64 6, label %2477
    i64 7, label %2488
  ]

2464:                                             ; preds = %Handler_0x1d90.exit.i85
  %2465 = add i32 %2406, %2365
  br label %__block_stub_0.17.exit

2466:                                             ; preds = %Handler_0x1d90.exit.i85
  %2467 = sub i32 %2406, %2365
  br label %__block_stub_0.17.exit

2468:                                             ; preds = %Handler_0x1d90.exit.i85
  %2469 = and i32 %2406, %2365
  br label %__block_stub_0.17.exit

2470:                                             ; preds = %Handler_0x1d90.exit.i85
  %2471 = or i32 %2406, %2365
  br label %__block_stub_0.17.exit

2472:                                             ; preds = %Handler_0x1d90.exit.i85
  %2473 = xor i32 %2406, %2365
  br label %__block_stub_0.17.exit

2474:                                             ; preds = %Handler_0x1d90.exit.i85
  %2475 = and i32 %2406, 65535
  %2476 = xor i32 %2475, 65535
  br label %__block_stub_0.17.exit

2477:                                             ; preds = %Handler_0x1d90.exit.i85
  %2478 = and i32 %2365, 15
  %2479 = trunc nuw nsw i32 %2478 to i8
  switch i8 %2479, label %2480 [
    i8 0, label %__block_stub_0.17.exit
    i8 1, label %2485
  ]

2480:                                             ; preds = %2477
  %2481 = add nsw i32 %2478, -1
  %2482 = zext nneg i32 %2481 to i64
  %2483 = shl nuw nsw i64 %2460, %2482
  %2484 = trunc i64 %2483 to i32
  br label %2485

2485:                                             ; preds = %2480, %2477
  %2486 = phi i32 [ %2484, %2480 ], [ %2406, %2477 ]
  %2487 = shl i32 %2486, 1
  br label %__block_stub_0.17.exit

2488:                                             ; preds = %Handler_0x1d90.exit.i85
  %2489 = and i32 %2365, 15
  %2490 = trunc nuw nsw i32 %2489 to i8
  switch i8 %2490, label %2493 [
    i8 0, label %__block_stub_0.17.exit
    i8 1, label %2491
  ]

2491:                                             ; preds = %2488
  %2492 = lshr i32 %2406, 1
  br label %__block_stub_0.17.exit

2493:                                             ; preds = %2488
  %2494 = add nsw i32 %2489, -1
  %2495 = zext nneg i32 %2494 to i64
  %2496 = lshr i64 %2460, %2495
  %2497 = lshr i64 %2496, 1
  %2498 = trunc nuw nsw i64 %2497 to i32
  br label %__block_stub_0.17.exit

2499:                                             ; preds = %Handler_0x1d90.exit.i85
  unreachable

__block_stub_0.17.exit:                           ; preds = %2464, %2466, %2468, %2470, %2472, %2474, %2477, %2485, %2488, %2491, %2493
  %2500 = phi i32 [ %2492, %2491 ], [ %2465, %2464 ], [ %2467, %2466 ], [ %2469, %2468 ], [ %2471, %2470 ], [ %2473, %2472 ], [ %2476, %2474 ], [ %2406, %2477 ], [ %2487, %2485 ], [ %2406, %2488 ], [ %2498, %2493 ]
  store i32 %2500, ptr %134, align 1, !alias.scope !3765
  %2501 = and i32 %2407, 65535
  %2502 = icmp eq i32 %2501, 0
  %2503 = zext i1 %2502 to i8
  store i8 %2503, ptr %333, align 1, !alias.scope !3768
  store i8 %2410, ptr %338, align 1, !alias.scope !3771
  store i8 %2413, ptr %408, align 1, !alias.scope !3774
  store i32 %443, ptr %73, align 1, !alias.scope !3777
  store i16 %2358, ptr %415, align 1, !alias.scope !3780
  store i16 1, ptr %0, align 2, !alias.scope !2745
  store i16 7, ptr %1, align 2, !alias.scope !2745
  store i16 255, ptr %2, align 2, !alias.scope !2745
  store i16 2, ptr %3, align 2, !alias.scope !2745
  %2504 = load i64, ptr %5, align 1, !alias.scope !3783
  %2505 = getelementptr inbounds nuw i8, ptr %4, i64 %2504
  %2506 = load i16, ptr %2505, align 1, !alias.scope !3786
  %2507 = zext i16 %2506 to i32
  store i32 %2507, ptr %10, align 1, !alias.scope !3789
  store i32 2, ptr %11, align 1, !alias.scope !3792
  %2508 = load i32, ptr %12, align 1, !alias.scope !3795
  %2509 = zext i32 %2453 to i64
  %2510 = load i64, ptr %17, align 1, !alias.scope !3798
  %2511 = add i64 %2510, -6368
  %2512 = tail call i64 @llvm.fshl.i64(i64 %2511, i64 %2511, i64 60)
  switch i64 %2512, label %2548 [
    i64 0, label %2513
    i64 1, label %2515
    i64 2, label %2517
    i64 3, label %2519
    i64 4, label %2521
    i64 5, label %2523
    i64 6, label %2526
    i64 7, label %2537
  ]

2513:                                             ; preds = %__block_stub_0.17.exit
  %2514 = add i32 %2508, %2453
  br label %Handler_0x1a30.exit.i88

2515:                                             ; preds = %__block_stub_0.17.exit
  %2516 = sub i32 %2453, %2508
  br label %Handler_0x1a30.exit.i88

2517:                                             ; preds = %__block_stub_0.17.exit
  %2518 = and i32 %2508, %2453
  br label %Handler_0x1a30.exit.i88

2519:                                             ; preds = %__block_stub_0.17.exit
  %2520 = or i32 %2508, %2453
  br label %Handler_0x1a30.exit.i88

2521:                                             ; preds = %__block_stub_0.17.exit
  %2522 = xor i32 %2508, %2453
  br label %Handler_0x1a30.exit.i88

2523:                                             ; preds = %__block_stub_0.17.exit
  %2524 = and i32 %2453, 65535
  %2525 = xor i32 %2524, 65535
  br label %Handler_0x1a30.exit.i88

2526:                                             ; preds = %__block_stub_0.17.exit
  %2527 = and i32 %2508, 15
  %2528 = trunc nuw nsw i32 %2527 to i8
  switch i8 %2528, label %2529 [
    i8 0, label %Handler_0x1a30.exit.i88
    i8 1, label %2534
  ]

2529:                                             ; preds = %2526
  %2530 = add nsw i32 %2527, -1
  %2531 = zext nneg i32 %2530 to i64
  %2532 = shl nuw nsw i64 %2509, %2531
  %2533 = trunc i64 %2532 to i32
  br label %2534

2534:                                             ; preds = %2529, %2526
  %2535 = phi i32 [ %2533, %2529 ], [ %2453, %2526 ]
  %2536 = shl i32 %2535, 1
  br label %Handler_0x1a30.exit.i88

2537:                                             ; preds = %__block_stub_0.17.exit
  %2538 = and i32 %2508, 15
  %2539 = trunc nuw nsw i32 %2538 to i8
  switch i8 %2539, label %2542 [
    i8 0, label %Handler_0x1a30.exit.i88
    i8 1, label %2540
  ]

2540:                                             ; preds = %2537
  %2541 = lshr i32 %2453, 1
  br label %Handler_0x1a30.exit.i88

2542:                                             ; preds = %2537
  %2543 = add nsw i32 %2538, -1
  %2544 = zext nneg i32 %2543 to i64
  %2545 = lshr i64 %2509, %2544
  %2546 = lshr i64 %2545, 1
  %2547 = trunc nuw nsw i64 %2546 to i32
  br label %Handler_0x1a30.exit.i88

2548:                                             ; preds = %__block_stub_0.17.exit
  unreachable

Handler_0x1a30.exit.i88:                          ; preds = %2542, %2540, %2537, %2534, %2526, %2523, %2521, %2519, %2517, %2515, %2513
  %2549 = phi i32 [ %2541, %2540 ], [ %2514, %2513 ], [ %2516, %2515 ], [ %2518, %2517 ], [ %2520, %2519 ], [ %2522, %2521 ], [ %2525, %2523 ], [ %2453, %2526 ], [ %2536, %2534 ], [ %2453, %2537 ], [ %2547, %2542 ]
  store i32 %2549, ptr %14, align 1, !alias.scope !3801
  store i32 %447, ptr %58, align 1, !alias.scope !3804
  %2550 = load i32, ptr %61, align 1, !alias.scope !3807
  %2551 = load i32, ptr %63, align 1, !alias.scope !3810
  %2552 = icmp ugt i32 %2550, %2551
  br i1 %2552, label %inst_0x1dba.i.i90, label %__block_stub_0.15.exit

inst_0x1dba.i.i90:                                ; preds = %Handler_0x1a30.exit.i88
  tail call void @exit(i32 1) #15, !noalias !3813
  unreachable

__block_stub_0.15.exit:                           ; preds = %Handler_0x1a30.exit.i88
  %2553 = load i64, ptr %66, align 1, !alias.scope !3816
  %2554 = load i32, ptr %68, align 1, !alias.scope !3819
  %2555 = trunc i32 %2554 to i16
  %2556 = getelementptr inbounds nuw i8, ptr %4, i64 %2553
  store i16 %2555, ptr %2556, align 1, !alias.scope !3822
  store i32 %2206, ptr %127, align 1, !alias.scope !3825
  store i16 %2358, ptr %420, align 1, !alias.scope !3828
  store i16 29, ptr %4, align 2, !alias.scope !2745
  %2557 = load i16, ptr %2505, align 1, !alias.scope !3831
  %2558 = zext i16 %2557 to i32
  store i32 %2558, ptr %10, align 1, !alias.scope !3834
  store i32 2, ptr %11, align 1, !alias.scope !3837
  %2559 = zext i32 %2549 to i64
  switch i64 %2512, label %2595 [
    i64 0, label %2560
    i64 1, label %2562
    i64 2, label %2564
    i64 3, label %2566
    i64 4, label %2568
    i64 5, label %2570
    i64 6, label %2573
    i64 7, label %2584
  ]

2560:                                             ; preds = %__block_stub_0.15.exit
  %2561 = add i32 %2549, %2508
  br label %Handler_0x1d90.exit.i92

2562:                                             ; preds = %__block_stub_0.15.exit
  %2563 = sub i32 %2549, %2508
  br label %Handler_0x1d90.exit.i92

2564:                                             ; preds = %__block_stub_0.15.exit
  %2565 = and i32 %2549, %2508
  br label %Handler_0x1d90.exit.i92

2566:                                             ; preds = %__block_stub_0.15.exit
  %2567 = or i32 %2549, %2508
  br label %Handler_0x1d90.exit.i92

2568:                                             ; preds = %__block_stub_0.15.exit
  %2569 = xor i32 %2549, %2508
  br label %Handler_0x1d90.exit.i92

2570:                                             ; preds = %__block_stub_0.15.exit
  %2571 = and i32 %2549, 65535
  %2572 = xor i32 %2571, 65535
  br label %Handler_0x1d90.exit.i92

2573:                                             ; preds = %__block_stub_0.15.exit
  %2574 = and i32 %2508, 15
  %2575 = trunc nuw nsw i32 %2574 to i8
  switch i8 %2575, label %2576 [
    i8 0, label %Handler_0x1d90.exit.i92
    i8 1, label %2581
  ]

2576:                                             ; preds = %2573
  %2577 = add nsw i32 %2574, -1
  %2578 = zext nneg i32 %2577 to i64
  %2579 = shl nuw nsw i64 %2559, %2578
  %2580 = trunc i64 %2579 to i32
  br label %2581

2581:                                             ; preds = %2576, %2573
  %2582 = phi i32 [ %2580, %2576 ], [ %2549, %2573 ]
  %2583 = shl i32 %2582, 1
  br label %Handler_0x1d90.exit.i92

2584:                                             ; preds = %__block_stub_0.15.exit
  %2585 = and i32 %2508, 15
  %2586 = trunc nuw nsw i32 %2585 to i8
  switch i8 %2586, label %2589 [
    i8 0, label %Handler_0x1d90.exit.i92
    i8 1, label %2587
  ]

2587:                                             ; preds = %2584
  %2588 = lshr i32 %2549, 1
  br label %Handler_0x1d90.exit.i92

2589:                                             ; preds = %2584
  %2590 = add nsw i32 %2585, -1
  %2591 = zext nneg i32 %2590 to i64
  %2592 = lshr i64 %2559, %2591
  %2593 = lshr i64 %2592, 1
  %2594 = trunc nuw nsw i64 %2593 to i32
  br label %Handler_0x1d90.exit.i92

2595:                                             ; preds = %__block_stub_0.15.exit
  unreachable

Handler_0x1d90.exit.i92:                          ; preds = %2560, %2562, %2564, %2566, %2568, %2570, %2573, %2581, %2584, %2587, %2589
  %2596 = phi i32 [ %2588, %2587 ], [ %2561, %2560 ], [ %2563, %2562 ], [ %2565, %2564 ], [ %2567, %2566 ], [ %2569, %2568 ], [ %2572, %2570 ], [ %2549, %2573 ], [ %2583, %2581 ], [ %2549, %2584 ], [ %2594, %2589 ]
  store i32 %2596, ptr %14, align 1, !alias.scope !3840
  store i32 %447, ptr %58, align 1, !alias.scope !3843
  %2597 = load i64, ptr %66, align 1, !alias.scope !3846
  %2598 = load i32, ptr %68, align 1, !alias.scope !3849
  %2599 = trunc i32 %2598 to i16
  %2600 = getelementptr inbounds nuw i8, ptr %4, i64 %2597
  store i16 %2599, ptr %2600, align 1, !alias.scope !3852
  store i32 1, ptr %72, align 1, !alias.scope !3855
  store i32 %443, ptr %73, align 1, !alias.scope !3858
  %2601 = load i64, ptr %421, align 1, !alias.scope !3861
  switch i64 %2601, label %2682 [
    i64 6592, label %2602
    i64 7120, label %2603
    i64 7104, label %2612
    i64 7184, label %2618
  ]

2602:                                             ; preds = %Handler_0x1d90.exit.i92
  store i8 0, ptr %435, align 1, !alias.scope !3864
  br label %__block_stub_0.24.exit

2603:                                             ; preds = %Handler_0x1d90.exit.i92
  %2604 = load i64, ptr %431, align 1, !alias.scope !3867, !noalias !3870
  %2605 = inttoptr i64 %2604 to ptr
  %2606 = tail call i32 @fflush(ptr %2605), !noalias !3873
  %2607 = load i64, ptr %434, align 1, !alias.scope !3877, !noalias !3870
  %2608 = inttoptr i64 %2607 to ptr
  %2609 = tail call i32 @getc(ptr %2608), !noalias !3873
  %2610 = icmp eq i32 %2609, -1
  %2611 = select i1 %2610, i32 65535, i32 %2609
  store i32 %2611, ptr %422, align 1, !alias.scope !3880, !noalias !3870
  br label %__block_stub_0.24.exit

2612:                                             ; preds = %Handler_0x1d90.exit.i92
  %2613 = load i8, ptr %422, align 1, !alias.scope !3883, !noalias !3886
  %2614 = load i64, ptr %431, align 1, !alias.scope !3889, !noalias !3886
  %2615 = zext i8 %2613 to i32
  %2616 = inttoptr i64 %2614 to ptr
  %2617 = tail call i32 @putc(i32 %2615, ptr %2616), !noalias !3892
  br label %__block_stub_0.24.exit

2618:                                             ; preds = %Handler_0x1d90.exit.i92
  %2619 = load i32, ptr %422, align 1, !alias.scope !3894, !noalias !3897
  %2620 = icmp ugt i32 %2619, 3
  br i1 %2620, label %inst_0x1c22.i.i.i, label %inst_0x1c1e.i.i.i

inst_0x1c1e.i.i.i:                                ; preds = %2618
  %2621 = shl nuw nsw i32 %2619, 3
  %2622 = zext nneg i32 %2621 to i64
  %2623 = getelementptr inbounds nuw i8, ptr %4, i64 %2622
  %2624 = getelementptr inbounds nuw i8, ptr %2623, i64 32000
  %2625 = load i64, ptr %2624, align 1, !alias.scope !3900, !noalias !3897
  %2626 = load i16, ptr %423, align 1, !alias.scope !3903, !noalias !3897
  switch i64 %2625, label %2681 [
    i64 7520, label %2627
    i64 7472, label %2634
    i64 7392, label %2641
    i64 7216, label %2655
  ]

2627:                                             ; preds = %inst_0x1c1e.i.i.i
  %2628 = icmp ugt i16 %2626, 1023
  br i1 %2628, label %inst_0x1d81.i.i.i.i, label %sub_0x1d60.33.exit.i.i.i

inst_0x1d81.i.i.i.i:                              ; preds = %2627
  tail call void @exit(i32 1) #15, !noalias !3906
  unreachable

sub_0x1d60.33.exit.i.i.i:                         ; preds = %2627
  %2629 = shl nuw nsw i16 %2626, 1
  %2630 = add nuw nsw i16 %2629, -15680
  %2631 = zext i16 %2630 to i64
  %2632 = getelementptr inbounds nuw i8, ptr %4, i64 %2631
  %2633 = load i16, ptr %2632, align 1, !alias.scope !3911, !noalias !3914
  store i16 %2633, ptr %433, align 1, !alias.scope !3915, !noalias !3914
  br label %__block_stub_0.24.exit

2634:                                             ; preds = %inst_0x1c1e.i.i.i
  %2635 = icmp ugt i16 %2626, 1023
  br i1 %2635, label %inst_0x1d51.i.i.i.i, label %sub_0x1d30.34.exit.i.i.i

inst_0x1d51.i.i.i.i:                              ; preds = %2634
  tail call void @exit(i32 1) #15, !noalias !3918
  unreachable

sub_0x1d30.34.exit.i.i.i:                         ; preds = %2634
  %2636 = load i16, ptr %430, align 1, !alias.scope !3922, !noalias !3925
  %2637 = shl nuw nsw i16 %2626, 1
  %2638 = add nuw nsw i16 %2637, -15680
  %2639 = zext i16 %2638 to i64
  %2640 = getelementptr inbounds nuw i8, ptr %4, i64 %2639
  store i16 %2636, ptr %2640, align 1, !alias.scope !3926, !noalias !3925
  br label %__block_stub_0.24.exit

2641:                                             ; preds = %inst_0x1c1e.i.i.i
  %2642 = load i16, ptr %430, align 1, !alias.scope !3929, !noalias !3932
  %2643 = zext i16 %2642 to i32
  %2644 = zext i16 %2626 to i32
  %2645 = add nuw nsw i32 %2643, %2644
  %2646 = icmp samesign ult i32 %2645, 2049
  br i1 %2646, label %sub_0x1ce0.35.exit.i.i.i, label %inst_0x1d28.i.i.i.i

inst_0x1d28.i.i.i.i:                              ; preds = %2641
  tail call void @exit(i32 1) #15, !noalias !3935
  unreachable

sub_0x1ce0.35.exit.i.i.i:                         ; preds = %2641
  %2647 = zext i16 %2642 to i64
  %2648 = zext i16 %2626 to i64
  %2649 = load i64, ptr %431, align 1, !alias.scope !3937, !noalias !3932
  %2650 = add nuw nsw i64 %2648, 52480
  %2651 = inttoptr i64 %2650 to ptr
  %2652 = inttoptr i64 %2649 to ptr
  %2653 = tail call i64 @fwrite(ptr nonnull %2651, i64 1, i64 %2647, ptr %2652), !noalias !3935
  %2654 = trunc i64 %2653 to i16
  store i16 %2654, ptr %432, align 1, !alias.scope !3940, !noalias !3932
  br label %__block_stub_0.24.exit

2655:                                             ; preds = %inst_0x1c1e.i.i.i
  %2656 = icmp ugt i16 %2626, 2047
  br i1 %2656, label %inst_0x1cce.i.i.i.i, label %inst_0x1c6b.i.i.i.i

inst_0x1cce.i.i.i.i:                              ; preds = %2655
  tail call void @exit(i32 1) #15, !noalias !3943
  unreachable

inst_0x1c6b.i.i.i.i:                              ; preds = %2655
  %2657 = add nuw nsw i16 %2626, -13056
  %2658 = zext i16 %2657 to i64
  %2659 = sub nuw nsw i16 2048, %2626
  %2660 = zext nneg i16 %2659 to i64
  %2661 = inttoptr i64 %2658 to ptr
  %2662 = tail call ptr @memchr(ptr nonnull %2661, i32 0, i64 %2660), !noalias !3943
  %2663 = icmp eq ptr %2662, null
  br i1 %2663, label %inst_0x1cce1.i.i.i.i, label %inst_0x1c82.i.i.i.i

inst_0x1cce1.i.i.i.i:                             ; preds = %inst_0x1c6b.i.i.i.i
  tail call void @exit(i32 1) #15, !noalias !3943
  unreachable

inst_0x1c82.i.i.i.i:                              ; preds = %inst_0x1c6b.i.i.i.i
  %2664 = load i16, ptr %424, align 1, !alias.scope !3947, !noalias !3950
  %2665 = load i16, ptr %425, align 1, !alias.scope !3951, !noalias !3950
  %2666 = zext i16 %2665 to i32
  %2667 = zext i16 %2664 to i32
  %2668 = add nuw nsw i32 %2666, %2667
  %2669 = icmp samesign ult i32 %2668, 2049
  br i1 %2669, label %inst_0x1c99.i.i.i.i, label %inst_0x1cce2.i.i.i.i

inst_0x1cce2.i.i.i.i:                             ; preds = %inst_0x1c82.i.i.i.i
  tail call void @exit(i32 1) #15, !noalias !3943
  unreachable

inst_0x1c99.i.i.i.i:                              ; preds = %inst_0x1c82.i.i.i.i
  %2670 = tail call ptr @fopen(ptr nonnull %2661, ptr nonnull inttoptr (i64 9196 to ptr)), !noalias !3943
  %2671 = icmp eq ptr %2670, null
  br i1 %2671, label %inst_0x1cdf.i.i.i.i, label %inst_0x1040.i.i.i.i

inst_0x1040.i.i.i.i:                              ; preds = %inst_0x1c99.i.i.i.i
  %2672 = load i16, ptr %426, align 1, !alias.scope !3954, !noalias !3950
  %2673 = zext i16 %2672 to i64
  %2674 = load i16, ptr %427, align 1, !alias.scope !3957, !noalias !3950
  %2675 = zext i16 %2674 to i64
  %2676 = add nuw nsw i64 %2673, 52480
  %2677 = inttoptr i64 %2676 to ptr
  %2678 = tail call i64 @fread(ptr nonnull %2677, i64 1, i64 %2675, ptr nonnull %2670), !noalias !3943
  %2679 = trunc i64 %2678 to i16
  store i16 %2679, ptr %428, align 1, !alias.scope !3960, !noalias !3950
  %2680 = tail call i32 @fclose(ptr nonnull %2670), !noalias !3943
  br label %__block_stub_0.24.exit

inst_0x1cdf.i.i.i.i:                              ; preds = %inst_0x1c99.i.i.i.i
  store i16 0, ptr %429, align 1, !alias.scope !3963, !noalias !3950
  br label %__block_stub_0.24.exit

2681:                                             ; preds = %inst_0x1c1e.i.i.i
  unreachable

inst_0x1c22.i.i.i:                                ; preds = %2618
  tail call void @exit(i32 1) #15, !noalias !3966
  unreachable

2682:                                             ; preds = %Handler_0x1d90.exit.i92
  unreachable

__block_stub_0.24.exit:                           ; preds = %2602, %2603, %2612, %sub_0x1d60.33.exit.i.i.i, %sub_0x1d30.34.exit.i.i.i, %sub_0x1ce0.35.exit.i.i.i, %inst_0x1040.i.i.i.i, %inst_0x1cdf.i.i.i.i
  %2683 = load i64, ptr %5, align 1, !alias.scope !3967
  %2684 = getelementptr inbounds nuw i8, ptr %4, i64 %2683
  %2685 = load i16, ptr %2684, align 1, !alias.scope !3970
  %2686 = zext i16 %2685 to i32
  store i32 %2686, ptr %10, align 1, !alias.scope !3973
  store i32 4, ptr %11, align 1, !alias.scope !3976
  %2687 = load i32, ptr %12, align 1, !alias.scope !3979
  %2688 = load i32, ptr %14, align 1, !alias.scope !3982
  %2689 = zext i32 %2688 to i64
  %2690 = load i64, ptr %17, align 1, !alias.scope !3985
  %2691 = add i64 %2690, -6368
  %2692 = tail call i64 @llvm.fshl.i64(i64 %2691, i64 %2691, i64 60)
  switch i64 %2692, label %2728 [
    i64 0, label %2693
    i64 1, label %2695
    i64 2, label %2697
    i64 3, label %2699
    i64 4, label %2701
    i64 5, label %2703
    i64 6, label %2706
    i64 7, label %2717
  ]

2693:                                             ; preds = %__block_stub_0.24.exit
  %2694 = add i32 %2688, %2687
  br label %Handler_0x1a30.exit.i94

2695:                                             ; preds = %__block_stub_0.24.exit
  %2696 = sub i32 %2688, %2687
  br label %Handler_0x1a30.exit.i94

2697:                                             ; preds = %__block_stub_0.24.exit
  %2698 = and i32 %2688, %2687
  br label %Handler_0x1a30.exit.i94

2699:                                             ; preds = %__block_stub_0.24.exit
  %2700 = or i32 %2688, %2687
  br label %Handler_0x1a30.exit.i94

2701:                                             ; preds = %__block_stub_0.24.exit
  %2702 = xor i32 %2688, %2687
  br label %Handler_0x1a30.exit.i94

2703:                                             ; preds = %__block_stub_0.24.exit
  %2704 = and i32 %2688, 65535
  %2705 = xor i32 %2704, 65535
  br label %Handler_0x1a30.exit.i94

2706:                                             ; preds = %__block_stub_0.24.exit
  %2707 = and i32 %2687, 15
  %2708 = trunc nuw nsw i32 %2707 to i8
  switch i8 %2708, label %2709 [
    i8 0, label %Handler_0x1a30.exit.i94
    i8 1, label %2714
  ]

2709:                                             ; preds = %2706
  %2710 = add nsw i32 %2707, -1
  %2711 = zext nneg i32 %2710 to i64
  %2712 = shl nuw nsw i64 %2689, %2711
  %2713 = trunc i64 %2712 to i32
  br label %2714

2714:                                             ; preds = %2709, %2706
  %2715 = phi i32 [ %2713, %2709 ], [ %2688, %2706 ]
  %2716 = shl i32 %2715, 1
  br label %Handler_0x1a30.exit.i94

2717:                                             ; preds = %__block_stub_0.24.exit
  %2718 = and i32 %2687, 15
  %2719 = trunc nuw nsw i32 %2718 to i8
  switch i8 %2719, label %2722 [
    i8 0, label %Handler_0x1a30.exit.i94
    i8 1, label %2720
  ]

2720:                                             ; preds = %2717
  %2721 = lshr i32 %2688, 1
  br label %Handler_0x1a30.exit.i94

2722:                                             ; preds = %2717
  %2723 = add nsw i32 %2718, -1
  %2724 = zext nneg i32 %2723 to i64
  %2725 = lshr i64 %2689, %2724
  %2726 = lshr i64 %2725, 1
  %2727 = trunc nuw nsw i64 %2726 to i32
  br label %Handler_0x1a30.exit.i94

2728:                                             ; preds = %__block_stub_0.24.exit
  unreachable

Handler_0x1a30.exit.i94:                          ; preds = %2722, %2720, %2717, %2714, %2706, %2703, %2701, %2699, %2697, %2695, %2693
  %2729 = phi i32 [ %2721, %2720 ], [ %2694, %2693 ], [ %2696, %2695 ], [ %2698, %2697 ], [ %2700, %2699 ], [ %2702, %2701 ], [ %2705, %2703 ], [ %2688, %2706 ], [ %2716, %2714 ], [ %2688, %2717 ], [ %2727, %2722 ]
  store i32 %2729, ptr %14, align 1, !alias.scope !3988
  %2730 = load i32, ptr %58, align 1, !alias.scope !3991
  %2731 = and i32 %2730, 255
  store i32 %2731, ptr %58, align 1, !alias.scope !3994
  %2732 = load i32, ptr %61, align 1, !alias.scope !3997
  %2733 = load i32, ptr %63, align 1, !alias.scope !4000
  %2734 = icmp ugt i32 %2732, %2733
  br i1 %2734, label %inst_0x1dba.i.i97, label %Handler_0x1d90.exit.i95

inst_0x1dba.i.i97:                                ; preds = %Handler_0x1a30.exit.i94
  tail call void @exit(i32 1) #15, !noalias !4003
  unreachable

Handler_0x1d90.exit.i95:                          ; preds = %Handler_0x1a30.exit.i94
  %2735 = load i64, ptr %66, align 1, !alias.scope !4006
  %2736 = load i32, ptr %68, align 1, !alias.scope !4009
  %2737 = trunc i32 %2736 to i16
  %2738 = getelementptr inbounds nuw i8, ptr %4, i64 %2735
  store i16 %2737, ptr %2738, align 1, !alias.scope !4012
  %2739 = load i16, ptr %414, align 1, !alias.scope !4015
  %2740 = zext i16 %2739 to i32
  %2741 = load i32, ptr %73, align 1, !alias.scope !4018
  %2742 = load i32, ptr %129, align 1, !alias.scope !4021
  %2743 = and i32 %2742, 255
  %2744 = load i32, ptr %132, align 1, !alias.scope !4024
  %2745 = load i32, ptr %134, align 1, !alias.scope !4027
  %2746 = zext i32 %2745 to i64
  switch i64 %2692, label %2782 [
    i64 0, label %2747
    i64 1, label %2749
    i64 2, label %2751
    i64 3, label %2753
    i64 4, label %2755
    i64 5, label %2757
    i64 6, label %2760
    i64 7, label %2771
  ]

2747:                                             ; preds = %Handler_0x1d90.exit.i95
  %2748 = add i32 %2745, %2744
  br label %__block_stub_0.13.exit

2749:                                             ; preds = %Handler_0x1d90.exit.i95
  %2750 = sub i32 %2745, %2744
  br label %__block_stub_0.13.exit

2751:                                             ; preds = %Handler_0x1d90.exit.i95
  %2752 = and i32 %2745, %2744
  br label %__block_stub_0.13.exit

2753:                                             ; preds = %Handler_0x1d90.exit.i95
  %2754 = or i32 %2745, %2744
  br label %__block_stub_0.13.exit

2755:                                             ; preds = %Handler_0x1d90.exit.i95
  %2756 = xor i32 %2745, %2744
  br label %__block_stub_0.13.exit

2757:                                             ; preds = %Handler_0x1d90.exit.i95
  %2758 = and i32 %2745, 65535
  %2759 = xor i32 %2758, 65535
  br label %__block_stub_0.13.exit

2760:                                             ; preds = %Handler_0x1d90.exit.i95
  %2761 = and i32 %2744, 15
  %2762 = trunc nuw nsw i32 %2761 to i8
  switch i8 %2762, label %2763 [
    i8 0, label %__block_stub_0.13.exit
    i8 1, label %2768
  ]

2763:                                             ; preds = %2760
  %2764 = add nsw i32 %2761, -1
  %2765 = zext nneg i32 %2764 to i64
  %2766 = shl nuw nsw i64 %2746, %2765
  %2767 = trunc i64 %2766 to i32
  br label %2768

2768:                                             ; preds = %2763, %2760
  %2769 = phi i32 [ %2767, %2763 ], [ %2745, %2760 ]
  %2770 = shl i32 %2769, 1
  br label %__block_stub_0.13.exit

2771:                                             ; preds = %Handler_0x1d90.exit.i95
  %2772 = and i32 %2744, 15
  %2773 = trunc nuw nsw i32 %2772 to i8
  switch i8 %2773, label %2776 [
    i8 0, label %__block_stub_0.13.exit
    i8 1, label %2774
  ]

2774:                                             ; preds = %2771
  %2775 = lshr i32 %2745, 1
  br label %__block_stub_0.13.exit

2776:                                             ; preds = %2771
  %2777 = add nsw i32 %2772, -1
  %2778 = zext nneg i32 %2777 to i64
  %2779 = lshr i64 %2746, %2778
  %2780 = lshr i64 %2779, 1
  %2781 = trunc nuw nsw i64 %2780 to i32
  br label %__block_stub_0.13.exit

2782:                                             ; preds = %Handler_0x1d90.exit.i95
  unreachable

__block_stub_0.13.exit:                           ; preds = %2747, %2749, %2751, %2753, %2755, %2757, %2760, %2768, %2771, %2774, %2776
  %2783 = phi i32 [ %2775, %2774 ], [ %2748, %2747 ], [ %2750, %2749 ], [ %2752, %2751 ], [ %2754, %2753 ], [ %2756, %2755 ], [ %2759, %2757 ], [ %2745, %2760 ], [ %2770, %2768 ], [ %2745, %2771 ], [ %2781, %2776 ]
  %2784 = and i32 %2741, 255
  %2785 = load i32, ptr %407, align 1
  %2786 = lshr i32 %2785, 15
  %2787 = trunc i32 %2786 to i8
  %2788 = and i8 %2787, 1
  %2789 = lshr i32 %2785, 16
  %2790 = trunc i32 %2789 to i8
  %2791 = and i8 %2790, 1
  %2792 = load i32, ptr %76, align 1, !alias.scope !4030
  %2793 = trunc i32 %2792 to i16
  store i16 %2793, ptr %387, align 1, !alias.scope !4033
  %2794 = load i16, ptr %2684, align 1, !alias.scope !4036
  %2795 = zext i16 %2794 to i32
  store i32 %2795, ptr %10, align 1, !alias.scope !4039
  store i32 4, ptr %11, align 1, !alias.scope !4042
  %2796 = zext i32 %2729 to i64
  switch i64 %2692, label %2832 [
    i64 0, label %2797
    i64 1, label %2799
    i64 2, label %2801
    i64 3, label %2803
    i64 4, label %2805
    i64 5, label %2807
    i64 6, label %2810
    i64 7, label %2821
  ]

2797:                                             ; preds = %__block_stub_0.13.exit
  %2798 = add i32 %2729, %2687
  br label %Handler_0x1d90.exit.i99

2799:                                             ; preds = %__block_stub_0.13.exit
  %2800 = sub i32 %2729, %2687
  br label %Handler_0x1d90.exit.i99

2801:                                             ; preds = %__block_stub_0.13.exit
  %2802 = and i32 %2729, %2687
  br label %Handler_0x1d90.exit.i99

2803:                                             ; preds = %__block_stub_0.13.exit
  %2804 = or i32 %2729, %2687
  br label %Handler_0x1d90.exit.i99

2805:                                             ; preds = %__block_stub_0.13.exit
  %2806 = xor i32 %2729, %2687
  br label %Handler_0x1d90.exit.i99

2807:                                             ; preds = %__block_stub_0.13.exit
  %2808 = and i32 %2729, 65535
  %2809 = xor i32 %2808, 65535
  br label %Handler_0x1d90.exit.i99

2810:                                             ; preds = %__block_stub_0.13.exit
  %2811 = and i32 %2687, 15
  %2812 = trunc nuw nsw i32 %2811 to i8
  switch i8 %2812, label %2813 [
    i8 0, label %Handler_0x1d90.exit.i99
    i8 1, label %2818
  ]

2813:                                             ; preds = %2810
  %2814 = add nsw i32 %2811, -1
  %2815 = zext nneg i32 %2814 to i64
  %2816 = shl nuw nsw i64 %2796, %2815
  %2817 = trunc i64 %2816 to i32
  br label %2818

2818:                                             ; preds = %2813, %2810
  %2819 = phi i32 [ %2817, %2813 ], [ %2729, %2810 ]
  %2820 = shl i32 %2819, 1
  br label %Handler_0x1d90.exit.i99

2821:                                             ; preds = %__block_stub_0.13.exit
  %2822 = and i32 %2687, 15
  %2823 = trunc nuw nsw i32 %2822 to i8
  switch i8 %2823, label %2826 [
    i8 0, label %Handler_0x1d90.exit.i99
    i8 1, label %2824
  ]

2824:                                             ; preds = %2821
  %2825 = lshr i32 %2729, 1
  br label %Handler_0x1d90.exit.i99

2826:                                             ; preds = %2821
  %2827 = add nsw i32 %2822, -1
  %2828 = zext nneg i32 %2827 to i64
  %2829 = lshr i64 %2796, %2828
  %2830 = lshr i64 %2829, 1
  %2831 = trunc nuw nsw i64 %2830 to i32
  br label %Handler_0x1d90.exit.i99

2832:                                             ; preds = %__block_stub_0.13.exit
  unreachable

Handler_0x1d90.exit.i99:                          ; preds = %2797, %2799, %2801, %2803, %2805, %2807, %2810, %2818, %2821, %2824, %2826
  %2833 = phi i32 [ %2825, %2824 ], [ %2798, %2797 ], [ %2800, %2799 ], [ %2802, %2801 ], [ %2804, %2803 ], [ %2806, %2805 ], [ %2809, %2807 ], [ %2729, %2810 ], [ %2820, %2818 ], [ %2729, %2821 ], [ %2831, %2826 ]
  store i32 %2833, ptr %14, align 1, !alias.scope !4045
  store i32 %2731, ptr %58, align 1, !alias.scope !4048
  %2834 = load i64, ptr %66, align 1, !alias.scope !4051
  %2835 = load i32, ptr %68, align 1, !alias.scope !4054
  %2836 = trunc i32 %2835 to i16
  %2837 = getelementptr inbounds nuw i8, ptr %4, i64 %2834
  store i16 %2836, ptr %2837, align 1, !alias.scope !4057
  store i32 0, ptr %72, align 1, !alias.scope !4060
  store i32 %2740, ptr %127, align 1, !alias.scope !4063
  store i32 217, ptr %128, align 1, !alias.scope !4066
  store i32 %2743, ptr %129, align 1, !alias.scope !4069
  %2838 = zext i32 %2783 to i64
  %2839 = load i64, ptr %392, align 1, !alias.scope !4072
  %2840 = add i64 %2839, -6368
  %2841 = tail call i64 @llvm.fshl.i64(i64 %2840, i64 %2840, i64 60)
  switch i64 %2841, label %2877 [
    i64 0, label %2842
    i64 1, label %2844
    i64 2, label %2846
    i64 3, label %2848
    i64 4, label %2850
    i64 5, label %2852
    i64 6, label %2855
    i64 7, label %2866
  ]

2842:                                             ; preds = %Handler_0x1d90.exit.i99
  %2843 = add i32 %2783, %2744
  br label %__block_stub_0.9.exit

2844:                                             ; preds = %Handler_0x1d90.exit.i99
  %2845 = sub i32 %2783, %2744
  br label %__block_stub_0.9.exit

2846:                                             ; preds = %Handler_0x1d90.exit.i99
  %2847 = and i32 %2783, %2744
  br label %__block_stub_0.9.exit

2848:                                             ; preds = %Handler_0x1d90.exit.i99
  %2849 = or i32 %2783, %2744
  br label %__block_stub_0.9.exit

2850:                                             ; preds = %Handler_0x1d90.exit.i99
  %2851 = xor i32 %2783, %2744
  br label %__block_stub_0.9.exit

2852:                                             ; preds = %Handler_0x1d90.exit.i99
  %2853 = and i32 %2783, 65535
  %2854 = xor i32 %2853, 65535
  br label %__block_stub_0.9.exit

2855:                                             ; preds = %Handler_0x1d90.exit.i99
  %2856 = and i32 %2744, 15
  %2857 = trunc nuw nsw i32 %2856 to i8
  switch i8 %2857, label %2858 [
    i8 0, label %__block_stub_0.9.exit
    i8 1, label %2863
  ]

2858:                                             ; preds = %2855
  %2859 = add nsw i32 %2856, -1
  %2860 = zext nneg i32 %2859 to i64
  %2861 = shl nuw nsw i64 %2838, %2860
  %2862 = trunc i64 %2861 to i32
  br label %2863

2863:                                             ; preds = %2858, %2855
  %2864 = phi i32 [ %2862, %2858 ], [ %2783, %2855 ]
  %2865 = shl i32 %2864, 1
  br label %__block_stub_0.9.exit

2866:                                             ; preds = %Handler_0x1d90.exit.i99
  %2867 = and i32 %2744, 15
  %2868 = trunc nuw nsw i32 %2867 to i8
  switch i8 %2868, label %2871 [
    i8 0, label %__block_stub_0.9.exit
    i8 1, label %2869
  ]

2869:                                             ; preds = %2866
  %2870 = lshr i32 %2783, 1
  br label %__block_stub_0.9.exit

2871:                                             ; preds = %2866
  %2872 = add nsw i32 %2867, -1
  %2873 = zext nneg i32 %2872 to i64
  %2874 = lshr i64 %2838, %2873
  %2875 = lshr i64 %2874, 1
  %2876 = trunc nuw nsw i64 %2875 to i32
  br label %__block_stub_0.9.exit

2877:                                             ; preds = %Handler_0x1d90.exit.i99
  unreachable

__block_stub_0.9.exit:                            ; preds = %2842, %2844, %2846, %2848, %2850, %2852, %2855, %2863, %2866, %2869, %2871
  %2878 = phi i32 [ %2870, %2869 ], [ %2843, %2842 ], [ %2845, %2844 ], [ %2847, %2846 ], [ %2849, %2848 ], [ %2851, %2850 ], [ %2854, %2852 ], [ %2783, %2855 ], [ %2865, %2863 ], [ %2783, %2866 ], [ %2876, %2871 ]
  store i32 %2878, ptr %134, align 1, !alias.scope !4075
  %2879 = and i32 %2785, 65535
  %2880 = icmp eq i32 %2879, 0
  %2881 = zext i1 %2880 to i8
  store i8 %2881, ptr %333, align 1, !alias.scope !4078
  store i8 %2788, ptr %338, align 1, !alias.scope !4081
  store i8 %2791, ptr %408, align 1, !alias.scope !4084
  store i32 %2784, ptr %73, align 1, !alias.scope !4087
  store i16 7, ptr %0, align 2, !alias.scope !2745
  store i16 7, ptr %1, align 2, !alias.scope !2745
  store i16 226, ptr %2, align 2, !alias.scope !2745
  store i16 3, ptr %3, align 2, !alias.scope !2745
  store i16 39, ptr %4, align 2, !alias.scope !2745
  %2882 = load i16, ptr %2684, align 1, !alias.scope !4090
  %2883 = zext i16 %2882 to i32
  store i32 %2883, ptr %10, align 1, !alias.scope !4093
  %2884 = zext i32 %2833 to i64
  switch i64 %2692, label %2920 [
    i64 0, label %2885
    i64 1, label %2887
    i64 2, label %2889
    i64 3, label %2891
    i64 4, label %2893
    i64 5, label %2895
    i64 6, label %2898
    i64 7, label %2909
  ]

2885:                                             ; preds = %__block_stub_0.9.exit
  %2886 = add i32 %2833, %2687
  br label %Handler_0x1d90.exit.i103

2887:                                             ; preds = %__block_stub_0.9.exit
  %2888 = sub i32 %2833, %2687
  br label %Handler_0x1d90.exit.i103

2889:                                             ; preds = %__block_stub_0.9.exit
  %2890 = and i32 %2833, %2687
  br label %Handler_0x1d90.exit.i103

2891:                                             ; preds = %__block_stub_0.9.exit
  %2892 = or i32 %2833, %2687
  br label %Handler_0x1d90.exit.i103

2893:                                             ; preds = %__block_stub_0.9.exit
  %2894 = xor i32 %2833, %2687
  br label %Handler_0x1d90.exit.i103

2895:                                             ; preds = %__block_stub_0.9.exit
  %2896 = and i32 %2833, 65535
  %2897 = xor i32 %2896, 65535
  br label %Handler_0x1d90.exit.i103

2898:                                             ; preds = %__block_stub_0.9.exit
  %2899 = and i32 %2687, 15
  %2900 = trunc nuw nsw i32 %2899 to i8
  switch i8 %2900, label %2901 [
    i8 0, label %Handler_0x1d90.exit.i103
    i8 1, label %2906
  ]

2901:                                             ; preds = %2898
  %2902 = add nsw i32 %2899, -1
  %2903 = zext nneg i32 %2902 to i64
  %2904 = shl nuw nsw i64 %2884, %2903
  %2905 = trunc i64 %2904 to i32
  br label %2906

2906:                                             ; preds = %2901, %2898
  %2907 = phi i32 [ %2905, %2901 ], [ %2833, %2898 ]
  %2908 = shl i32 %2907, 1
  br label %Handler_0x1d90.exit.i103

2909:                                             ; preds = %__block_stub_0.9.exit
  %2910 = and i32 %2687, 15
  %2911 = trunc nuw nsw i32 %2910 to i8
  switch i8 %2911, label %2914 [
    i8 0, label %Handler_0x1d90.exit.i103
    i8 1, label %2912
  ]

2912:                                             ; preds = %2909
  %2913 = lshr i32 %2833, 1
  br label %Handler_0x1d90.exit.i103

2914:                                             ; preds = %2909
  %2915 = add nsw i32 %2910, -1
  %2916 = zext nneg i32 %2915 to i64
  %2917 = lshr i64 %2884, %2916
  %2918 = lshr i64 %2917, 1
  %2919 = trunc nuw nsw i64 %2918 to i32
  br label %Handler_0x1d90.exit.i103

2920:                                             ; preds = %__block_stub_0.9.exit
  unreachable

Handler_0x1d90.exit.i103:                         ; preds = %2885, %2887, %2889, %2891, %2893, %2895, %2898, %2906, %2909, %2912, %2914
  %2921 = phi i32 [ %2913, %2912 ], [ %2886, %2885 ], [ %2888, %2887 ], [ %2890, %2889 ], [ %2892, %2891 ], [ %2894, %2893 ], [ %2897, %2895 ], [ %2833, %2898 ], [ %2908, %2906 ], [ %2833, %2909 ], [ %2919, %2914 ]
  %2922 = load i64, ptr %66, align 1, !alias.scope !4096
  %2923 = load i32, ptr %68, align 1, !alias.scope !4099
  %2924 = trunc i32 %2923 to i16
  %2925 = getelementptr inbounds nuw i8, ptr %4, i64 %2922
  store i16 %2924, ptr %2925, align 1, !alias.scope !4102
  %2926 = load i64, ptr %436, align 1, !alias.scope !4105
  %2927 = add i64 %2926, -6496
  %2928 = tail call i64 @llvm.fshl.i64(i64 %2927, i64 %2927, i64 60)
  switch i64 %2928, label %2950 [
    i64 0, label %2929
    i64 1, label %2932
    i64 2, label %2936
    i64 3, label %2939
    i64 4, label %2943
    i64 5, label %2946
  ]

2929:                                             ; preds = %Handler_0x1d90.exit.i103
  %2930 = load i8, ptr %439, align 1, !alias.scope !4108
  %2931 = zext i8 %2930 to i32
  br label %Handler_0x1a90.exit.i

2932:                                             ; preds = %Handler_0x1d90.exit.i103
  %2933 = load i8, ptr %439, align 1, !alias.scope !4111
  %2934 = icmp eq i8 %2933, 0
  %2935 = zext i1 %2934 to i32
  br label %Handler_0x1a90.exit.i

2936:                                             ; preds = %Handler_0x1d90.exit.i103
  %2937 = load i8, ptr %438, align 1, !alias.scope !4114
  %2938 = zext i8 %2937 to i32
  br label %Handler_0x1a90.exit.i

2939:                                             ; preds = %Handler_0x1d90.exit.i103
  %2940 = load i8, ptr %438, align 1, !alias.scope !4117
  %2941 = icmp eq i8 %2940, 0
  %2942 = zext i1 %2941 to i32
  br label %Handler_0x1a90.exit.i

2943:                                             ; preds = %Handler_0x1d90.exit.i103
  %2944 = load i8, ptr %437, align 1, !alias.scope !4120
  %2945 = zext i8 %2944 to i32
  br label %Handler_0x1a90.exit.i

2946:                                             ; preds = %Handler_0x1d90.exit.i103
  %2947 = load i8, ptr %437, align 1, !alias.scope !4123
  %2948 = icmp eq i8 %2947, 0
  %2949 = zext i1 %2948 to i32
  br label %Handler_0x1a90.exit.i

2950:                                             ; preds = %Handler_0x1d90.exit.i103
  unreachable

Handler_0x1a90.exit.i:                            ; preds = %2946, %2943, %2939, %2936, %2932, %2929
  %2951 = phi i32 [ %2949, %2946 ], [ %2931, %2929 ], [ %2935, %2932 ], [ %2938, %2936 ], [ %2942, %2939 ], [ %2945, %2943 ]
  store i32 %2951, ptr %440, align 1, !alias.scope !4126
  %2952 = load i32, ptr %441, align 1, !alias.scope !4129
  %2953 = icmp eq i32 %2952, 0
  br i1 %2953, label %inst_0x1de81.i.i, label %Handler_0x1dc0.exit.i

inst_0x1de81.i.i:                                 ; preds = %Handler_0x1a90.exit.i
  %2954 = load i32, ptr %442, align 1, !alias.scope !4132
  %2955 = add i32 %2954, 6
  store i32 %2955, ptr %442, align 1, !alias.scope !4135
  br label %Handler_0x1dc0.exit.i

Handler_0x1dc0.exit.i:                            ; preds = %inst_0x1de81.i.i, %Handler_0x1a90.exit.i
  %2956 = load i16, ptr %2684, align 1, !alias.scope !4138
  %2957 = zext i16 %2956 to i32
  store i32 %2957, ptr %10, align 1, !alias.scope !4141
  store i32 226, ptr %11, align 1, !alias.scope !4144
  %2958 = zext i32 %2921 to i64
  switch i64 %2692, label %2994 [
    i64 0, label %2959
    i64 1, label %2961
    i64 2, label %2963
    i64 3, label %2965
    i64 4, label %2967
    i64 5, label %2969
    i64 6, label %2972
    i64 7, label %2983
  ]

2959:                                             ; preds = %Handler_0x1dc0.exit.i
  %2960 = add i32 %2921, %2687
  br label %Handler_0x1a30.exit1.i104

2961:                                             ; preds = %Handler_0x1dc0.exit.i
  %2962 = sub i32 %2921, %2687
  br label %Handler_0x1a30.exit1.i104

2963:                                             ; preds = %Handler_0x1dc0.exit.i
  %2964 = and i32 %2921, %2687
  br label %Handler_0x1a30.exit1.i104

2965:                                             ; preds = %Handler_0x1dc0.exit.i
  %2966 = or i32 %2921, %2687
  br label %Handler_0x1a30.exit1.i104

2967:                                             ; preds = %Handler_0x1dc0.exit.i
  %2968 = xor i32 %2921, %2687
  br label %Handler_0x1a30.exit1.i104

2969:                                             ; preds = %Handler_0x1dc0.exit.i
  %2970 = and i32 %2921, 65535
  %2971 = xor i32 %2970, 65535
  br label %Handler_0x1a30.exit1.i104

2972:                                             ; preds = %Handler_0x1dc0.exit.i
  %2973 = and i32 %2687, 15
  %2974 = trunc nuw nsw i32 %2973 to i8
  switch i8 %2974, label %2975 [
    i8 0, label %Handler_0x1a30.exit1.i104
    i8 1, label %2980
  ]

2975:                                             ; preds = %2972
  %2976 = add nsw i32 %2973, -1
  %2977 = zext nneg i32 %2976 to i64
  %2978 = shl nuw nsw i64 %2958, %2977
  %2979 = trunc i64 %2978 to i32
  br label %2980

2980:                                             ; preds = %2975, %2972
  %2981 = phi i32 [ %2979, %2975 ], [ %2921, %2972 ]
  %2982 = shl i32 %2981, 1
  br label %Handler_0x1a30.exit1.i104

2983:                                             ; preds = %Handler_0x1dc0.exit.i
  %2984 = and i32 %2687, 15
  %2985 = trunc nuw nsw i32 %2984 to i8
  switch i8 %2985, label %2988 [
    i8 0, label %Handler_0x1a30.exit1.i104
    i8 1, label %2986
  ]

2986:                                             ; preds = %2983
  %2987 = lshr i32 %2921, 1
  br label %Handler_0x1a30.exit1.i104

2988:                                             ; preds = %2983
  %2989 = add nsw i32 %2984, -1
  %2990 = zext nneg i32 %2989 to i64
  %2991 = lshr i64 %2958, %2990
  %2992 = lshr i64 %2991, 1
  %2993 = trunc nuw nsw i64 %2992 to i32
  br label %Handler_0x1a30.exit1.i104

2994:                                             ; preds = %Handler_0x1dc0.exit.i
  unreachable

Handler_0x1a30.exit1.i104:                        ; preds = %2988, %2986, %2983, %2980, %2972, %2969, %2967, %2965, %2963, %2961, %2959
  %2995 = phi i32 [ %2987, %2986 ], [ %2960, %2959 ], [ %2962, %2961 ], [ %2964, %2963 ], [ %2966, %2965 ], [ %2968, %2967 ], [ %2971, %2969 ], [ %2921, %2972 ], [ %2982, %2980 ], [ %2921, %2983 ], [ %2993, %2988 ]
  store i32 %2995, ptr %14, align 1, !alias.scope !4147
  store i32 %2731, ptr %58, align 1, !alias.scope !4150
  %2996 = icmp ult i32 %2732, %2733
  br i1 %2996, label %__block_stub_0.4.exit, label %inst_0x1dba.i2.i105

inst_0x1dba.i2.i105:                              ; preds = %Handler_0x1a30.exit1.i104
  tail call void @exit(i32 1) #15, !noalias !4153
  unreachable

__block_stub_0.4.exit:                            ; preds = %Handler_0x1a30.exit1.i104
  %2997 = load i64, ptr %66, align 1, !alias.scope !4156
  %2998 = load i32, ptr %68, align 1, !alias.scope !4159
  %2999 = trunc i32 %2998 to i16
  %3000 = getelementptr inbounds nuw i8, ptr %4, i64 %2997
  store i16 %2999, ptr %3000, align 1, !alias.scope !4162
  br label %block_0xc.i
}
