; ModuleID = 'OutputModule'
source_filename = "OutputModule"

; Function Attrs: alwaysinline mustprogress sspstrong uwtable
define dso_local void @__vm_stub.26(ptr noalias noundef %memory) local_unnamed_addr #0 {
entry:
  %0 = getelementptr inbounds nuw i8, ptr %4, i64 32160
  %1 = load i64, ptr %0, align 1
  %2 = getelementptr inbounds nuw i8, ptr %4, i64 %1
  %3 = load i16, ptr %2, align 1
  %4 = zext i16 %3 to i32
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 49820
  store i32 %4, ptr %5, align 1
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 49816
  store i32 4, ptr %6, align 1
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 49816
  %8 = load i32, ptr %7, align 1
  %9 = getelementptr inbounds nuw i8, ptr %4, i64 49820
  %10 = load i32, ptr %9, align 1
  %11 = zext i32 %10 to i64
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 32096
  %13 = load i64, ptr %12, align 1
  %14 = add i64 %13, -6368
  %15 = tail call i64 @llvm.fshl.i64(i64 %14, i64 %14, i64 60)
  switch i64 %15, label %51 [
    i64 0, label %16
    i64 1, label %18
    i64 2, label %20
    i64 3, label %22
    i64 4, label %24
    i64 5, label %26
    i64 6, label %29
    i64 7, label %40
  ]

16:                                               ; preds = %entry
  %17 = add i32 %10, %8
  br label %Handler_0x1a30.exit.i

18:                                               ; preds = %entry
  %19 = sub i32 %10, %8
  br label %Handler_0x1a30.exit.i

20:                                               ; preds = %entry
  %21 = and i32 %10, %8
  br label %Handler_0x1a30.exit.i

22:                                               ; preds = %entry
  %23 = or i32 %10, %8
  br label %Handler_0x1a30.exit.i

24:                                               ; preds = %entry
  %25 = xor i32 %10, %8
  br label %Handler_0x1a30.exit.i

26:                                               ; preds = %entry
  %27 = and i32 %10, 65535
  %28 = xor i32 %27, 65535
  br label %Handler_0x1a30.exit.i

29:                                               ; preds = %entry
  %30 = and i32 %8, 15
  %31 = trunc nuw nsw i32 %30 to i8
  switch i8 %31, label %32 [
    i8 0, label %Handler_0x1a30.exit.i
    i8 1, label %37
  ]

32:                                               ; preds = %29
  %33 = add nsw i32 %30, -1
  %34 = zext nneg i32 %33 to i64
  %35 = shl nuw nsw i64 %11, %34
  %36 = trunc i64 %35 to i32
  br label %37

37:                                               ; preds = %32, %29
  %38 = phi i32 [ %36, %32 ], [ %10, %29 ]
  %39 = shl i32 %38, 1
  br label %Handler_0x1a30.exit.i

40:                                               ; preds = %entry
  %41 = and i32 %8, 15
  %42 = trunc nuw nsw i32 %41 to i8
  switch i8 %42, label %45 [
    i8 0, label %Handler_0x1a30.exit.i
    i8 1, label %43
  ]

43:                                               ; preds = %40
  %44 = lshr i32 %10, 1
  br label %Handler_0x1a30.exit.i

45:                                               ; preds = %40
  %46 = add nsw i32 %41, -1
  %47 = zext nneg i32 %46 to i64
  %48 = lshr i64 %11, %47
  %49 = lshr i64 %48, 1
  %50 = trunc nuw nsw i64 %49 to i32
  br label %Handler_0x1a30.exit.i

51:                                               ; preds = %entry
  unreachable

Handler_0x1a30.exit.i:                            ; preds = %45, %43, %40, %37, %29, %26, %24, %22, %20, %18, %16
  %52 = phi i32 [ %44, %43 ], [ %17, %16 ], [ %19, %18 ], [ %21, %20 ], [ %23, %22 ], [ %25, %24 ], [ %28, %26 ], [ %10, %29 ], [ %39, %37 ], [ %10, %40 ], [ %50, %45 ]
  store i32 %52, ptr %9, align 1
  %53 = getelementptr inbounds nuw i8, ptr %4, i64 49820
  %54 = load i32, ptr %53, align 1
  %55 = and i32 %54, 255
  store i32 %55, ptr %53, align 1
  %56 = getelementptr inbounds nuw i8, ptr %4, i64 49820
  %57 = load i32, ptr %56, align 1
  %58 = getelementptr inbounds nuw i8, ptr %4, i64 32856
  %59 = load i32, ptr %58, align 1
  %60 = icmp ugt i32 %57, %59
  br i1 %60, label %inst_0x1dba.i.i, label %__block_stub_0.25.exit

inst_0x1dba.i.i:                                  ; preds = %Handler_0x1a30.exit.i
  tail call void @exit(i32 1) #3
  unreachable

__block_stub_0.25.exit:                           ; preds = %Handler_0x1a30.exit.i
  %61 = getelementptr inbounds nuw i8, ptr %4, i64 32160
  %62 = load i64, ptr %61, align 1
  %63 = getelementptr inbounds nuw i8, ptr %4, i64 49820
  %64 = load i32, ptr %63, align 1
  %65 = trunc i32 %64 to i16
  %66 = getelementptr inbounds nuw i8, ptr %4, i64 %62
  store i16 %65, ptr %66, align 1
  %67 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %68 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %69 = load i32, ptr %68, align 1
  %70 = and i32 %69, 255
  %71 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %72 = load i32, ptr %71, align 1
  %73 = trunc i32 %72 to i16
  %74 = getelementptr inbounds nuw i8, ptr %4, i64 51932
  store i16 %73, ptr %74, align 1
  store i16 8, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 14, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 13, ptr inttoptr (i64 99656 to ptr), align 2
  store i16 4, ptr inttoptr (i64 99660 to ptr), align 2
  store i16 4, ptr inttoptr (i64 99664 to ptr), align 2
  %75 = load i16, ptr %2, align 1
  %76 = zext i16 %75 to i32
  store i32 %76, ptr %5, align 1
  store i32 4, ptr %6, align 1
  %77 = zext i32 %52 to i64
  switch i64 %15, label %113 [
    i64 0, label %78
    i64 1, label %80
    i64 2, label %82
    i64 3, label %84
    i64 4, label %86
    i64 5, label %88
    i64 6, label %91
    i64 7, label %102
  ]

78:                                               ; preds = %__block_stub_0.25.exit
  %79 = add i32 %52, %8
  br label %Handler_0x1d90.exit.i

80:                                               ; preds = %__block_stub_0.25.exit
  %81 = sub i32 %52, %8
  br label %Handler_0x1d90.exit.i

82:                                               ; preds = %__block_stub_0.25.exit
  %83 = and i32 %52, %8
  br label %Handler_0x1d90.exit.i

84:                                               ; preds = %__block_stub_0.25.exit
  %85 = or i32 %52, %8
  br label %Handler_0x1d90.exit.i

86:                                               ; preds = %__block_stub_0.25.exit
  %87 = xor i32 %52, %8
  br label %Handler_0x1d90.exit.i

88:                                               ; preds = %__block_stub_0.25.exit
  %89 = and i32 %52, 65535
  %90 = xor i32 %89, 65535
  br label %Handler_0x1d90.exit.i

91:                                               ; preds = %__block_stub_0.25.exit
  %92 = and i32 %8, 15
  %93 = trunc nuw nsw i32 %92 to i8
  switch i8 %93, label %94 [
    i8 0, label %Handler_0x1d90.exit.i
    i8 1, label %99
  ]

94:                                               ; preds = %91
  %95 = add nsw i32 %92, -1
  %96 = zext nneg i32 %95 to i64
  %97 = shl nuw nsw i64 %77, %96
  %98 = trunc i64 %97 to i32
  br label %99

99:                                               ; preds = %94, %91
  %100 = phi i32 [ %98, %94 ], [ %52, %91 ]
  %101 = shl i32 %100, 1
  br label %Handler_0x1d90.exit.i

102:                                              ; preds = %__block_stub_0.25.exit
  %103 = and i32 %8, 15
  %104 = trunc nuw nsw i32 %103 to i8
  switch i8 %104, label %107 [
    i8 0, label %Handler_0x1d90.exit.i
    i8 1, label %105
  ]

105:                                              ; preds = %102
  %106 = lshr i32 %52, 1
  br label %Handler_0x1d90.exit.i

107:                                              ; preds = %102
  %108 = add nsw i32 %103, -1
  %109 = zext nneg i32 %108 to i64
  %110 = lshr i64 %77, %109
  %111 = lshr i64 %110, 1
  %112 = trunc nuw nsw i64 %111 to i32
  br label %Handler_0x1d90.exit.i

113:                                              ; preds = %__block_stub_0.25.exit
  unreachable

Handler_0x1d90.exit.i:                            ; preds = %107, %105, %102, %99, %91, %88, %86, %84, %82, %80, %78
  %114 = phi i32 [ %106, %105 ], [ %79, %78 ], [ %81, %80 ], [ %83, %82 ], [ %85, %84 ], [ %87, %86 ], [ %90, %88 ], [ %52, %91 ], [ %101, %99 ], [ %52, %102 ], [ %112, %107 ]
  store i32 %114, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %115 = load i64, ptr %61, align 1
  %116 = load i32, ptr %63, align 1
  %117 = trunc i32 %116 to i16
  %118 = getelementptr inbounds nuw i8, ptr %4, i64 %115
  store i16 %117, ptr %118, align 1
  store i32 0, ptr %67, align 1
  %119 = getelementptr inbounds nuw i8, ptr %4, i64 51932
  %120 = load i16, ptr %119, align 1
  %121 = zext i16 %120 to i32
  %122 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  store i32 %121, ptr %122, align 1
  %123 = getelementptr inbounds nuw i8, ptr %4, i64 49796
  store i32 13, ptr %123, align 1
  %124 = getelementptr inbounds nuw i8, ptr %4, i64 49796
  %125 = load i32, ptr %124, align 1
  %126 = and i32 %125, 255
  store i32 %126, ptr %124, align 1
  %127 = getelementptr inbounds nuw i8, ptr %4, i64 49796
  %128 = load i32, ptr %127, align 1
  %129 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %130 = load i32, ptr %129, align 1
  %131 = zext i32 %130 to i64
  switch i64 %15, label %167 [
    i64 0, label %132
    i64 1, label %134
    i64 2, label %136
    i64 3, label %138
    i64 4, label %140
    i64 5, label %142
    i64 6, label %145
    i64 7, label %156
  ]

132:                                              ; preds = %Handler_0x1d90.exit.i
  %133 = add i32 %130, %128
  br label %Handler_0x1a30.exit1.i

134:                                              ; preds = %Handler_0x1d90.exit.i
  %135 = sub i32 %130, %128
  br label %Handler_0x1a30.exit1.i

136:                                              ; preds = %Handler_0x1d90.exit.i
  %137 = and i32 %130, %128
  br label %Handler_0x1a30.exit1.i

138:                                              ; preds = %Handler_0x1d90.exit.i
  %139 = or i32 %130, %128
  br label %Handler_0x1a30.exit1.i

140:                                              ; preds = %Handler_0x1d90.exit.i
  %141 = xor i32 %130, %128
  br label %Handler_0x1a30.exit1.i

142:                                              ; preds = %Handler_0x1d90.exit.i
  %143 = and i32 %130, 65535
  %144 = xor i32 %143, 65535
  br label %Handler_0x1a30.exit1.i

145:                                              ; preds = %Handler_0x1d90.exit.i
  %146 = and i32 %128, 15
  %147 = trunc nuw nsw i32 %146 to i8
  switch i8 %147, label %148 [
    i8 0, label %Handler_0x1a30.exit1.i
    i8 1, label %153
  ]

148:                                              ; preds = %145
  %149 = add nsw i32 %146, -1
  %150 = zext nneg i32 %149 to i64
  %151 = shl nuw nsw i64 %131, %150
  %152 = trunc i64 %151 to i32
  br label %153

153:                                              ; preds = %148, %145
  %154 = phi i32 [ %152, %148 ], [ %130, %145 ]
  %155 = shl i32 %154, 1
  br label %Handler_0x1a30.exit1.i

156:                                              ; preds = %Handler_0x1d90.exit.i
  %157 = and i32 %128, 15
  %158 = trunc nuw nsw i32 %157 to i8
  switch i8 %158, label %161 [
    i8 0, label %Handler_0x1a30.exit1.i
    i8 1, label %159
  ]

159:                                              ; preds = %156
  %160 = lshr i32 %130, 1
  br label %Handler_0x1a30.exit1.i

161:                                              ; preds = %156
  %162 = add nsw i32 %157, -1
  %163 = zext nneg i32 %162 to i64
  %164 = lshr i64 %131, %163
  %165 = lshr i64 %164, 1
  %166 = trunc nuw nsw i64 %165 to i32
  br label %Handler_0x1a30.exit1.i

167:                                              ; preds = %Handler_0x1d90.exit.i
  unreachable

Handler_0x1a30.exit1.i:                           ; preds = %161, %159, %156, %153, %145, %142, %140, %138, %136, %134, %132
  %168 = phi i32 [ %160, %159 ], [ %133, %132 ], [ %135, %134 ], [ %137, %136 ], [ %139, %138 ], [ %141, %140 ], [ %144, %142 ], [ %130, %145 ], [ %155, %153 ], [ %130, %156 ], [ %166, %161 ]
  store i32 %168, ptr %129, align 1
  store i32 %70, ptr %68, align 1
  %169 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %170 = load i32, ptr %169, align 1
  %171 = zext i32 %170 to i64
  %172 = add nuw nsw i64 %171, 2
  %173 = getelementptr inbounds nuw i8, ptr %4, i64 32860
  %174 = load i32, ptr %173, align 1
  %175 = zext i32 %174 to i64
  %176 = icmp samesign ugt i64 %172, %175
  br i1 %176, label %inst_0x1dba.i2.i, label %Handler_0x1d90.exit3.i

inst_0x1dba.i2.i:                                 ; preds = %Handler_0x1a30.exit1.i
  tail call void @exit(i32 1) #3
  unreachable

Handler_0x1d90.exit3.i:                           ; preds = %Handler_0x1a30.exit1.i
  %177 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %178 = load i32, ptr %177, align 1
  %179 = zext i32 %178 to i64
  %180 = getelementptr inbounds nuw i8, ptr %4, i64 32184
  %181 = load i64, ptr %180, align 1
  %182 = getelementptr i8, ptr %4, i64 %181
  %183 = getelementptr i8, ptr %182, i64 %179
  %184 = load i8, ptr %183, align 1
  %185 = zext i8 %184 to i32
  %186 = getelementptr inbounds nuw i8, ptr %4, i64 49800
  store i32 %185, ptr %186, align 1
  %187 = getelementptr inbounds nuw i8, ptr %4, i64 49812
  %188 = getelementptr inbounds nuw i8, ptr %4, i64 49812
  %189 = load i32, ptr %188, align 1
  %190 = zext i32 %168 to i64
  switch i64 %15, label %226 [
    i64 0, label %191
    i64 1, label %193
    i64 2, label %195
    i64 3, label %197
    i64 4, label %199
    i64 5, label %201
    i64 6, label %204
    i64 7, label %215
  ]

191:                                              ; preds = %Handler_0x1d90.exit3.i
  %192 = add i32 %189, %168
  br label %Handler_0x1a30.exit4.i

193:                                              ; preds = %Handler_0x1d90.exit3.i
  %194 = sub i32 %168, %189
  br label %Handler_0x1a30.exit4.i

195:                                              ; preds = %Handler_0x1d90.exit3.i
  %196 = and i32 %189, %168
  br label %Handler_0x1a30.exit4.i

197:                                              ; preds = %Handler_0x1d90.exit3.i
  %198 = or i32 %189, %168
  br label %Handler_0x1a30.exit4.i

199:                                              ; preds = %Handler_0x1d90.exit3.i
  %200 = xor i32 %189, %168
  br label %Handler_0x1a30.exit4.i

201:                                              ; preds = %Handler_0x1d90.exit3.i
  %202 = and i32 %168, 65535
  %203 = xor i32 %202, 65535
  br label %Handler_0x1a30.exit4.i

204:                                              ; preds = %Handler_0x1d90.exit3.i
  %205 = and i32 %189, 15
  %206 = trunc nuw nsw i32 %205 to i8
  switch i8 %206, label %207 [
    i8 0, label %Handler_0x1a30.exit4.i
    i8 1, label %212
  ]

207:                                              ; preds = %204
  %208 = add nsw i32 %205, -1
  %209 = zext nneg i32 %208 to i64
  %210 = shl nuw nsw i64 %190, %209
  %211 = trunc i64 %210 to i32
  br label %212

212:                                              ; preds = %207, %204
  %213 = phi i32 [ %211, %207 ], [ %168, %204 ]
  %214 = shl i32 %213, 1
  br label %Handler_0x1a30.exit4.i

215:                                              ; preds = %Handler_0x1d90.exit3.i
  %216 = and i32 %189, 15
  %217 = trunc nuw nsw i32 %216 to i8
  switch i8 %217, label %220 [
    i8 0, label %Handler_0x1a30.exit4.i
    i8 1, label %218
  ]

218:                                              ; preds = %215
  %219 = lshr i32 %168, 1
  br label %Handler_0x1a30.exit4.i

220:                                              ; preds = %215
  %221 = add nsw i32 %216, -1
  %222 = zext nneg i32 %221 to i64
  %223 = lshr i64 %190, %222
  %224 = lshr i64 %223, 1
  %225 = trunc nuw nsw i64 %224 to i32
  br label %Handler_0x1a30.exit4.i

226:                                              ; preds = %Handler_0x1d90.exit3.i
  unreachable

Handler_0x1a30.exit4.i:                           ; preds = %220, %218, %215, %212, %204, %201, %199, %197, %195, %193, %191
  %227 = phi i32 [ %219, %218 ], [ %192, %191 ], [ %194, %193 ], [ %196, %195 ], [ %198, %197 ], [ %200, %199 ], [ %203, %201 ], [ %168, %204 ], [ %214, %212 ], [ %168, %215 ], [ %225, %220 ]
  %228 = getelementptr inbounds nuw i8, ptr %4, i64 49808
  %229 = getelementptr inbounds nuw i8, ptr %4, i64 49808
  %230 = load i32, ptr %229, align 1
  %231 = zext i32 %230 to i64
  %232 = getelementptr i8, ptr %182, i64 %231
  %233 = load i8, ptr %232, align 1
  %234 = zext i8 %233 to i32
  store i32 %234, ptr %229, align 1
  store i32 8, ptr %187, align 1
  %235 = zext i32 %227 to i64
  %236 = getelementptr inbounds nuw i8, ptr %4, i64 32144
  %237 = load i64, ptr %236, align 1
  %238 = add i64 %237, -6368
  %239 = tail call i64 @llvm.fshl.i64(i64 %238, i64 %238, i64 60)
  switch i64 %239, label %275 [
    i64 0, label %240
    i64 1, label %242
    i64 2, label %244
    i64 3, label %246
    i64 4, label %248
    i64 5, label %250
    i64 6, label %253
    i64 7, label %264
  ]

240:                                              ; preds = %Handler_0x1a30.exit4.i
  %241 = add i32 %227, %189
  br label %Handler_0x1a30.exit5.i

242:                                              ; preds = %Handler_0x1a30.exit4.i
  %243 = sub i32 %227, %189
  br label %Handler_0x1a30.exit5.i

244:                                              ; preds = %Handler_0x1a30.exit4.i
  %245 = and i32 %227, %189
  br label %Handler_0x1a30.exit5.i

246:                                              ; preds = %Handler_0x1a30.exit4.i
  %247 = or i32 %227, %189
  br label %Handler_0x1a30.exit5.i

248:                                              ; preds = %Handler_0x1a30.exit4.i
  %249 = xor i32 %227, %189
  br label %Handler_0x1a30.exit5.i

250:                                              ; preds = %Handler_0x1a30.exit4.i
  %251 = and i32 %227, 65535
  %252 = xor i32 %251, 65535
  br label %Handler_0x1a30.exit5.i

253:                                              ; preds = %Handler_0x1a30.exit4.i
  %254 = and i32 %189, 15
  %255 = trunc nuw nsw i32 %254 to i8
  switch i8 %255, label %256 [
    i8 0, label %Handler_0x1a30.exit5.i
    i8 1, label %261
  ]

256:                                              ; preds = %253
  %257 = add nsw i32 %254, -1
  %258 = zext nneg i32 %257 to i64
  %259 = shl nuw nsw i64 %235, %258
  %260 = trunc i64 %259 to i32
  br label %261

261:                                              ; preds = %256, %253
  %262 = phi i32 [ %260, %256 ], [ %227, %253 ]
  %263 = shl i32 %262, 1
  br label %Handler_0x1a30.exit5.i

264:                                              ; preds = %Handler_0x1a30.exit4.i
  %265 = and i32 %189, 15
  %266 = trunc nuw nsw i32 %265 to i8
  switch i8 %266, label %269 [
    i8 0, label %Handler_0x1a30.exit5.i
    i8 1, label %267
  ]

267:                                              ; preds = %264
  %268 = lshr i32 %227, 1
  br label %Handler_0x1a30.exit5.i

269:                                              ; preds = %264
  %270 = add nsw i32 %265, -1
  %271 = zext nneg i32 %270 to i64
  %272 = lshr i64 %235, %271
  %273 = lshr i64 %272, 1
  %274 = trunc nuw nsw i64 %273 to i32
  br label %Handler_0x1a30.exit5.i

275:                                              ; preds = %Handler_0x1a30.exit4.i
  unreachable

Handler_0x1a30.exit5.i:                           ; preds = %269, %267, %264, %261, %253, %250, %248, %246, %244, %242, %240
  %276 = phi i32 [ %268, %267 ], [ %241, %240 ], [ %243, %242 ], [ %245, %244 ], [ %247, %246 ], [ %249, %248 ], [ %252, %250 ], [ %227, %253 ], [ %263, %261 ], [ %227, %264 ], [ %274, %269 ]
  store i32 %276, ptr %228, align 1
  %277 = getelementptr inbounds nuw i8, ptr %4, i64 49800
  %278 = load i32, ptr %277, align 1
  %279 = zext i32 %278 to i64
  %280 = getelementptr inbounds nuw i8, ptr %4, i64 32120
  %281 = load i64, ptr %280, align 1
  %282 = add i64 %281, -6368
  %283 = tail call i64 @llvm.fshl.i64(i64 %282, i64 %282, i64 60)
  switch i64 %283, label %319 [
    i64 0, label %284
    i64 1, label %286
    i64 2, label %288
    i64 3, label %290
    i64 4, label %292
    i64 5, label %294
    i64 6, label %297
    i64 7, label %308
  ]

284:                                              ; preds = %Handler_0x1a30.exit5.i
  %285 = add i32 %278, %276
  br label %__block_stub_0.2.exit

286:                                              ; preds = %Handler_0x1a30.exit5.i
  %287 = sub i32 %278, %276
  br label %__block_stub_0.2.exit

288:                                              ; preds = %Handler_0x1a30.exit5.i
  %289 = and i32 %278, %276
  br label %__block_stub_0.2.exit

290:                                              ; preds = %Handler_0x1a30.exit5.i
  %291 = or i32 %278, %276
  br label %__block_stub_0.2.exit

292:                                              ; preds = %Handler_0x1a30.exit5.i
  %293 = xor i32 %278, %276
  br label %__block_stub_0.2.exit

294:                                              ; preds = %Handler_0x1a30.exit5.i
  %295 = and i32 %278, 65535
  %296 = xor i32 %295, 65535
  br label %__block_stub_0.2.exit

297:                                              ; preds = %Handler_0x1a30.exit5.i
  %298 = and i32 %276, 15
  %299 = trunc nuw nsw i32 %298 to i8
  switch i8 %299, label %300 [
    i8 0, label %__block_stub_0.2.exit
    i8 1, label %305
  ]

300:                                              ; preds = %297
  %301 = add nsw i32 %298, -1
  %302 = zext nneg i32 %301 to i64
  %303 = shl nuw nsw i64 %279, %302
  %304 = trunc i64 %303 to i32
  br label %305

305:                                              ; preds = %300, %297
  %306 = phi i32 [ %304, %300 ], [ %278, %297 ]
  %307 = shl i32 %306, 1
  br label %__block_stub_0.2.exit

308:                                              ; preds = %Handler_0x1a30.exit5.i
  %309 = and i32 %276, 15
  %310 = trunc nuw nsw i32 %309 to i8
  switch i8 %310, label %313 [
    i8 0, label %__block_stub_0.2.exit
    i8 1, label %311
  ]

311:                                              ; preds = %308
  %312 = lshr i32 %278, 1
  br label %__block_stub_0.2.exit

313:                                              ; preds = %308
  %314 = add nsw i32 %309, -1
  %315 = zext nneg i32 %314 to i64
  %316 = lshr i64 %279, %315
  %317 = lshr i64 %316, 1
  %318 = trunc nuw nsw i64 %317 to i32
  br label %__block_stub_0.2.exit

319:                                              ; preds = %Handler_0x1a30.exit5.i
  unreachable

__block_stub_0.2.exit:                            ; preds = %313, %311, %308, %305, %297, %294, %292, %290, %288, %286, %284
  %320 = phi i32 [ %312, %311 ], [ %285, %284 ], [ %287, %286 ], [ %289, %288 ], [ %291, %290 ], [ %293, %292 ], [ %296, %294 ], [ %278, %297 ], [ %307, %305 ], [ %278, %308 ], [ %318, %313 ]
  store i32 %320, ptr %277, align 1
  %321 = getelementptr inbounds nuw i8, ptr %4, i64 49800
  %322 = load i32, ptr %321, align 1
  %323 = and i32 %322, 255
  %324 = getelementptr inbounds nuw i8, ptr %4, i64 49800
  %325 = load i16, ptr %324, align 1
  %326 = icmp eq i16 %325, 0
  %327 = zext i1 %326 to i8
  %328 = getelementptr inbounds nuw i8, ptr %4, i64 51938
  store i8 %327, ptr %328, align 1
  %329 = load i32, ptr %324, align 1
  %330 = lshr i32 %329, 15
  %331 = trunc i32 %330 to i8
  %332 = and i8 %331, 1
  %333 = getelementptr inbounds nuw i8, ptr %4, i64 51936
  store i8 %332, ptr %333, align 1
  store i32 %323, ptr %321, align 1
  %334 = getelementptr inbounds nuw i8, ptr %4, i64 49800
  %335 = load i32, ptr %334, align 1
  %336 = trunc i32 %335 to i16
  %337 = getelementptr inbounds nuw i8, ptr %4, i64 51920
  store i16 %336, ptr %337, align 1
  %338 = load i16, ptr %2, align 1
  %339 = zext i16 %338 to i32
  store i32 %339, ptr %5, align 1
  %340 = zext i32 %114 to i64
  switch i64 %15, label %376 [
    i64 0, label %341
    i64 1, label %343
    i64 2, label %345
    i64 3, label %347
    i64 4, label %349
    i64 5, label %351
    i64 6, label %354
    i64 7, label %365
  ]

341:                                              ; preds = %__block_stub_0.2.exit
  %342 = add i32 %114, %8
  br label %__block_stub_0.1.exit

343:                                              ; preds = %__block_stub_0.2.exit
  %344 = sub i32 %114, %8
  br label %__block_stub_0.1.exit

345:                                              ; preds = %__block_stub_0.2.exit
  %346 = and i32 %114, %8
  br label %__block_stub_0.1.exit

347:                                              ; preds = %__block_stub_0.2.exit
  %348 = or i32 %114, %8
  br label %__block_stub_0.1.exit

349:                                              ; preds = %__block_stub_0.2.exit
  %350 = xor i32 %114, %8
  br label %__block_stub_0.1.exit

351:                                              ; preds = %__block_stub_0.2.exit
  %352 = and i32 %114, 65535
  %353 = xor i32 %352, 65535
  br label %__block_stub_0.1.exit

354:                                              ; preds = %__block_stub_0.2.exit
  %355 = and i32 %8, 15
  %356 = trunc nuw nsw i32 %355 to i8
  switch i8 %356, label %357 [
    i8 0, label %__block_stub_0.1.exit
    i8 1, label %362
  ]

357:                                              ; preds = %354
  %358 = add nsw i32 %355, -1
  %359 = zext nneg i32 %358 to i64
  %360 = shl nuw nsw i64 %340, %359
  %361 = trunc i64 %360 to i32
  br label %362

362:                                              ; preds = %357, %354
  %363 = phi i32 [ %361, %357 ], [ %114, %354 ]
  %364 = shl i32 %363, 1
  br label %__block_stub_0.1.exit

365:                                              ; preds = %__block_stub_0.2.exit
  %366 = and i32 %8, 15
  %367 = trunc nuw nsw i32 %366 to i8
  switch i8 %367, label %370 [
    i8 0, label %__block_stub_0.1.exit
    i8 1, label %368
  ]

368:                                              ; preds = %365
  %369 = lshr i32 %114, 1
  br label %__block_stub_0.1.exit

370:                                              ; preds = %365
  %371 = add nsw i32 %366, -1
  %372 = zext nneg i32 %371 to i64
  %373 = lshr i64 %340, %372
  %374 = lshr i64 %373, 1
  %375 = trunc nuw nsw i64 %374 to i32
  br label %__block_stub_0.1.exit

376:                                              ; preds = %__block_stub_0.2.exit
  unreachable

__block_stub_0.1.exit:                            ; preds = %370, %368, %365, %362, %354, %351, %349, %347, %345, %343, %341
  %377 = phi i32 [ %369, %368 ], [ %342, %341 ], [ %344, %343 ], [ %346, %345 ], [ %348, %347 ], [ %350, %349 ], [ %353, %351 ], [ %114, %354 ], [ %364, %362 ], [ %114, %365 ], [ %375, %370 ]
  %378 = load i64, ptr %61, align 1
  %379 = load i32, ptr %63, align 1
  %380 = trunc i32 %379 to i16
  %381 = getelementptr inbounds nuw i8, ptr %4, i64 %378
  store i16 %380, ptr %381, align 1
  store i32 0, ptr %67, align 1
  store i32 %70, ptr %68, align 1
  %382 = getelementptr inbounds nuw i8, ptr %4, i64 51918
  store i16 %73, ptr %382, align 1
  %383 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %384 = getelementptr inbounds nuw i8, ptr %4, i64 32168
  %385 = getelementptr inbounds nuw i8, ptr %4, i64 49804
  %386 = getelementptr inbounds nuw i8, ptr %4, i64 49804
  %387 = getelementptr inbounds nuw i8, ptr %4, i64 32104
  %388 = getelementptr inbounds nuw i8, ptr %4, i64 49804
  %389 = getelementptr inbounds nuw i8, ptr %4, i64 49804
  %390 = getelementptr inbounds nuw i8, ptr %4, i64 32864
  %391 = getelementptr inbounds nuw i8, ptr %4, i64 32192
  %392 = getelementptr inbounds nuw i8, ptr %4, i64 49804
  %393 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %394 = getelementptr inbounds nuw i8, ptr %4, i64 32152
  %395 = getelementptr inbounds nuw i8, ptr %4, i64 49808
  %396 = getelementptr inbounds nuw i8, ptr %4, i64 49812
  %397 = getelementptr inbounds nuw i8, ptr %4, i64 32168
  %398 = getelementptr inbounds nuw i8, ptr %4, i64 49804
  %399 = getelementptr inbounds nuw i8, ptr %4, i64 51928
  %400 = getelementptr inbounds nuw i8, ptr %4, i64 51920
  %401 = getelementptr inbounds nuw i8, ptr %4, i64 51928
  %402 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %403 = getelementptr inbounds nuw i8, ptr %4, i64 51937
  %404 = getelementptr inbounds nuw i8, ptr %4, i64 49796
  %405 = getelementptr inbounds nuw i8, ptr %4, i64 32128
  %406 = getelementptr inbounds nuw i8, ptr %4, i64 49804
  %407 = getelementptr inbounds nuw i8, ptr %4, i64 32192
  %408 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %409 = getelementptr inbounds nuw i8, ptr %4, i64 51918
  %410 = getelementptr inbounds nuw i8, ptr %4, i64 51908
  %411 = getelementptr inbounds nuw i8, ptr %4, i64 51910
  %412 = getelementptr inbounds nuw i8, ptr %4, i64 51910
  %413 = getelementptr inbounds nuw i8, ptr %4, i64 32112
  %414 = getelementptr inbounds nuw i8, ptr %4, i64 51908
  %415 = getelementptr inbounds nuw i8, ptr %4, i64 51906
  %416 = getelementptr inbounds nuw i8, ptr %4, i64 32040
  %417 = getelementptr inbounds nuw i8, ptr %4, i64 51936
  %418 = getelementptr inbounds nuw i8, ptr %4, i64 51937
  %419 = getelementptr inbounds nuw i8, ptr %4, i64 51938
  %420 = getelementptr inbounds nuw i8, ptr %4, i64 49812
  %421 = getelementptr inbounds nuw i8, ptr %4, i64 49812
  %422 = getelementptr inbounds nuw i8, ptr %4, i64 49312
  br label %block_0xc.i

block_0xc.i:                                      ; preds = %__block_stub_0.4.exit, %__block_stub_0.1.exit
  %423 = phi i32 [ %2801, %__block_stub_0.4.exit ], [ %168, %__block_stub_0.1.exit ]
  %424 = phi i32 [ %2529, %__block_stub_0.4.exit ], [ %59, %__block_stub_0.1.exit ]
  %425 = phi i32 [ %2528, %__block_stub_0.4.exit ], [ %57, %__block_stub_0.1.exit ]
  %426 = phi i64 [ %2488, %__block_stub_0.4.exit ], [ %13, %__block_stub_0.1.exit ]
  %427 = phi i32 [ %2915, %__block_stub_0.4.exit ], [ %377, %__block_stub_0.1.exit ]
  %428 = phi i32 [ %2486, %__block_stub_0.4.exit ], [ %8, %__block_stub_0.1.exit ]
  %429 = phi i64 [ %2482, %__block_stub_0.4.exit ], [ %1, %__block_stub_0.1.exit ]
  store i16 7, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 14, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 66, ptr inttoptr (i64 99656 to ptr), align 2
  store i16 3, ptr inttoptr (i64 99660 to ptr), align 2
  store i16 12, ptr inttoptr (i64 99664 to ptr), align 2
  %430 = getelementptr inbounds nuw i8, ptr %4, i64 %429
  %431 = load i16, ptr %430, align 1
  %432 = zext i16 %431 to i32
  store i32 %432, ptr %5, align 1
  store i32 3, ptr %6, align 1
  %433 = zext i32 %427 to i64
  %434 = add i64 %426, -6368
  %435 = tail call i64 @llvm.fshl.i64(i64 %434, i64 %434, i64 60)
  switch i64 %435, label %471 [
    i64 0, label %436
    i64 1, label %438
    i64 2, label %440
    i64 3, label %442
    i64 4, label %444
    i64 5, label %446
    i64 6, label %449
    i64 7, label %460
  ]

436:                                              ; preds = %block_0xc.i
  %437 = add i32 %428, %427
  br label %Handler_0x1a30.exit.i6

438:                                              ; preds = %block_0xc.i
  %439 = sub i32 %427, %428
  br label %Handler_0x1a30.exit.i6

440:                                              ; preds = %block_0xc.i
  %441 = and i32 %428, %427
  br label %Handler_0x1a30.exit.i6

442:                                              ; preds = %block_0xc.i
  %443 = or i32 %428, %427
  br label %Handler_0x1a30.exit.i6

444:                                              ; preds = %block_0xc.i
  %445 = xor i32 %428, %427
  br label %Handler_0x1a30.exit.i6

446:                                              ; preds = %block_0xc.i
  %447 = and i32 %427, 65535
  %448 = xor i32 %447, 65535
  br label %Handler_0x1a30.exit.i6

449:                                              ; preds = %block_0xc.i
  %450 = and i32 %428, 15
  %451 = trunc nuw nsw i32 %450 to i8
  switch i8 %451, label %452 [
    i8 0, label %Handler_0x1a30.exit.i6
    i8 1, label %457
  ]

452:                                              ; preds = %449
  %453 = add nsw i32 %450, -1
  %454 = zext nneg i32 %453 to i64
  %455 = shl nuw nsw i64 %433, %454
  %456 = trunc i64 %455 to i32
  br label %457

457:                                              ; preds = %452, %449
  %458 = phi i32 [ %456, %452 ], [ %427, %449 ]
  %459 = shl i32 %458, 1
  br label %Handler_0x1a30.exit.i6

460:                                              ; preds = %block_0xc.i
  %461 = and i32 %428, 15
  %462 = trunc nuw nsw i32 %461 to i8
  switch i8 %462, label %465 [
    i8 0, label %Handler_0x1a30.exit.i6
    i8 1, label %463
  ]

463:                                              ; preds = %460
  %464 = lshr i32 %427, 1
  br label %Handler_0x1a30.exit.i6

465:                                              ; preds = %460
  %466 = add nsw i32 %461, -1
  %467 = zext nneg i32 %466 to i64
  %468 = lshr i64 %433, %467
  %469 = lshr i64 %468, 1
  %470 = trunc nuw nsw i64 %469 to i32
  br label %Handler_0x1a30.exit.i6

471:                                              ; preds = %block_0xc.i
  unreachable

Handler_0x1a30.exit.i6:                           ; preds = %465, %463, %460, %457, %449, %446, %444, %442, %440, %438, %436
  %472 = phi i32 [ %464, %463 ], [ %437, %436 ], [ %439, %438 ], [ %441, %440 ], [ %443, %442 ], [ %445, %444 ], [ %448, %446 ], [ %427, %449 ], [ %459, %457 ], [ %427, %460 ], [ %470, %465 ]
  store i32 %472, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %473 = icmp ugt i32 %425, %424
  br i1 %473, label %inst_0x1dba.i.i13, label %Handler_0x1d90.exit.i7

inst_0x1dba.i.i13:                                ; preds = %Handler_0x1a30.exit.i6
  tail call void @exit(i32 1) #3
  unreachable

Handler_0x1d90.exit.i7:                           ; preds = %Handler_0x1a30.exit.i6
  %474 = load i64, ptr %61, align 1
  %475 = load i32, ptr %63, align 1
  %476 = trunc i32 %475 to i16
  %477 = getelementptr inbounds nuw i8, ptr %4, i64 %474
  store i16 %476, ptr %477, align 1
  %478 = load i16, ptr %430, align 1
  %479 = zext i16 %478 to i32
  store i32 %479, ptr %383, align 1
  %480 = load i64, ptr %384, align 1
  %481 = getelementptr inbounds nuw i8, ptr %4, i64 %480
  %482 = load i16, ptr %481, align 1
  %483 = zext i16 %482 to i32
  store i32 %483, ptr %385, align 1
  store i32 2, ptr %187, align 1
  %484 = load i32, ptr %188, align 1
  %485 = load i32, ptr %386, align 1
  %486 = zext i32 %485 to i64
  %487 = load i64, ptr %387, align 1
  %488 = add i64 %487, -6368
  %489 = tail call i64 @llvm.fshl.i64(i64 %488, i64 %488, i64 60)
  switch i64 %489, label %525 [
    i64 0, label %490
    i64 1, label %492
    i64 2, label %494
    i64 3, label %496
    i64 4, label %498
    i64 5, label %500
    i64 6, label %503
    i64 7, label %514
  ]

490:                                              ; preds = %Handler_0x1d90.exit.i7
  %491 = add i32 %485, %484
  br label %Handler_0x1a30.exit1.i8

492:                                              ; preds = %Handler_0x1d90.exit.i7
  %493 = sub i32 %485, %484
  br label %Handler_0x1a30.exit1.i8

494:                                              ; preds = %Handler_0x1d90.exit.i7
  %495 = and i32 %485, %484
  br label %Handler_0x1a30.exit1.i8

496:                                              ; preds = %Handler_0x1d90.exit.i7
  %497 = or i32 %485, %484
  br label %Handler_0x1a30.exit1.i8

498:                                              ; preds = %Handler_0x1d90.exit.i7
  %499 = xor i32 %485, %484
  br label %Handler_0x1a30.exit1.i8

500:                                              ; preds = %Handler_0x1d90.exit.i7
  %501 = and i32 %485, 65535
  %502 = xor i32 %501, 65535
  br label %Handler_0x1a30.exit1.i8

503:                                              ; preds = %Handler_0x1d90.exit.i7
  %504 = and i32 %484, 15
  %505 = trunc nuw nsw i32 %504 to i8
  switch i8 %505, label %506 [
    i8 0, label %Handler_0x1a30.exit1.i8
    i8 1, label %511
  ]

506:                                              ; preds = %503
  %507 = add nsw i32 %504, -1
  %508 = zext nneg i32 %507 to i64
  %509 = shl nuw nsw i64 %486, %508
  %510 = trunc i64 %509 to i32
  br label %511

511:                                              ; preds = %506, %503
  %512 = phi i32 [ %510, %506 ], [ %485, %503 ]
  %513 = shl i32 %512, 1
  br label %Handler_0x1a30.exit1.i8

514:                                              ; preds = %Handler_0x1d90.exit.i7
  %515 = and i32 %484, 15
  %516 = trunc nuw nsw i32 %515 to i8
  switch i8 %516, label %519 [
    i8 0, label %Handler_0x1a30.exit1.i8
    i8 1, label %517
  ]

517:                                              ; preds = %514
  %518 = lshr i32 %485, 1
  br label %Handler_0x1a30.exit1.i8

519:                                              ; preds = %514
  %520 = add nsw i32 %515, -1
  %521 = zext nneg i32 %520 to i64
  %522 = lshr i64 %486, %521
  %523 = lshr i64 %522, 1
  %524 = trunc nuw nsw i64 %523 to i32
  br label %Handler_0x1a30.exit1.i8

525:                                              ; preds = %Handler_0x1d90.exit.i7
  unreachable

Handler_0x1a30.exit1.i8:                          ; preds = %519, %517, %514, %511, %503, %500, %498, %496, %494, %492, %490
  %526 = phi i32 [ %518, %517 ], [ %491, %490 ], [ %493, %492 ], [ %495, %494 ], [ %497, %496 ], [ %499, %498 ], [ %502, %500 ], [ %485, %503 ], [ %513, %511 ], [ %485, %514 ], [ %524, %519 ]
  store i32 %526, ptr %386, align 1
  %527 = load i32, ptr %388, align 1
  %528 = and i32 %527, 255
  store i32 %528, ptr %388, align 1
  %529 = load i32, ptr %389, align 1
  %530 = zext i32 %529 to i64
  %531 = add nuw nsw i64 %530, 2
  %532 = load i32, ptr %390, align 1
  %533 = zext i32 %532 to i64
  %534 = icmp samesign ugt i64 %531, %533
  br i1 %534, label %inst_0x1dba.i2.i12, label %Handler_0x1d90.exit3.i9

inst_0x1dba.i2.i12:                               ; preds = %Handler_0x1a30.exit1.i8
  tail call void @exit(i32 1) #3
  unreachable

Handler_0x1d90.exit3.i9:                          ; preds = %Handler_0x1a30.exit1.i8
  %535 = load i64, ptr %391, align 1
  %536 = load i32, ptr %392, align 1
  %537 = zext i32 %536 to i64
  %538 = load i32, ptr %393, align 1
  %539 = trunc i32 %538 to i8
  %540 = getelementptr i8, ptr %4, i64 %535
  %541 = getelementptr i8, ptr %540, i64 %537
  store i8 %539, ptr %541, align 1
  %542 = zext i32 %526 to i64
  switch i64 %435, label %578 [
    i64 0, label %543
    i64 1, label %545
    i64 2, label %547
    i64 3, label %549
    i64 4, label %551
    i64 5, label %553
    i64 6, label %556
    i64 7, label %567
  ]

543:                                              ; preds = %Handler_0x1d90.exit3.i9
  %544 = add i32 %526, %484
  br label %Handler_0x1a30.exit4.i10

545:                                              ; preds = %Handler_0x1d90.exit3.i9
  %546 = sub i32 %526, %484
  br label %Handler_0x1a30.exit4.i10

547:                                              ; preds = %Handler_0x1d90.exit3.i9
  %548 = and i32 %526, %484
  br label %Handler_0x1a30.exit4.i10

549:                                              ; preds = %Handler_0x1d90.exit3.i9
  %550 = or i32 %526, %484
  br label %Handler_0x1a30.exit4.i10

551:                                              ; preds = %Handler_0x1d90.exit3.i9
  %552 = xor i32 %526, %484
  br label %Handler_0x1a30.exit4.i10

553:                                              ; preds = %Handler_0x1d90.exit3.i9
  %554 = and i32 %526, 65535
  %555 = xor i32 %554, 65535
  br label %Handler_0x1a30.exit4.i10

556:                                              ; preds = %Handler_0x1d90.exit3.i9
  %557 = and i32 %484, 15
  %558 = trunc nuw nsw i32 %557 to i8
  switch i8 %558, label %559 [
    i8 0, label %Handler_0x1a30.exit4.i10
    i8 1, label %564
  ]

559:                                              ; preds = %556
  %560 = add nsw i32 %557, -1
  %561 = zext nneg i32 %560 to i64
  %562 = shl nuw nsw i64 %542, %561
  %563 = trunc i64 %562 to i32
  br label %564

564:                                              ; preds = %559, %556
  %565 = phi i32 [ %563, %559 ], [ %526, %556 ]
  %566 = shl i32 %565, 1
  br label %Handler_0x1a30.exit4.i10

567:                                              ; preds = %Handler_0x1d90.exit3.i9
  %568 = and i32 %484, 15
  %569 = trunc nuw nsw i32 %568 to i8
  switch i8 %569, label %572 [
    i8 0, label %Handler_0x1a30.exit4.i10
    i8 1, label %570
  ]

570:                                              ; preds = %567
  %571 = lshr i32 %526, 1
  br label %Handler_0x1a30.exit4.i10

572:                                              ; preds = %567
  %573 = add nsw i32 %568, -1
  %574 = zext nneg i32 %573 to i64
  %575 = lshr i64 %542, %574
  %576 = lshr i64 %575, 1
  %577 = trunc nuw nsw i64 %576 to i32
  br label %Handler_0x1a30.exit4.i10

578:                                              ; preds = %Handler_0x1d90.exit3.i9
  unreachable

Handler_0x1a30.exit4.i10:                         ; preds = %572, %570, %567, %564, %556, %553, %551, %549, %547, %545, %543
  %579 = phi i32 [ %571, %570 ], [ %544, %543 ], [ %546, %545 ], [ %548, %547 ], [ %550, %549 ], [ %552, %551 ], [ %555, %553 ], [ %526, %556 ], [ %566, %564 ], [ %526, %567 ], [ %577, %572 ]
  store i32 %579, ptr %228, align 1
  store i32 8, ptr %187, align 1
  %580 = zext i32 %423 to i64
  %581 = load i64, ptr %394, align 1
  %582 = add i64 %581, -6368
  %583 = tail call i64 @llvm.fshl.i64(i64 %582, i64 %582, i64 60)
  switch i64 %583, label %619 [
    i64 0, label %584
    i64 1, label %586
    i64 2, label %588
    i64 3, label %590
    i64 4, label %592
    i64 5, label %594
    i64 6, label %597
    i64 7, label %608
  ]

584:                                              ; preds = %Handler_0x1a30.exit4.i10
  %585 = add i32 %484, %423
  br label %Handler_0x1a30.exit5.i11

586:                                              ; preds = %Handler_0x1a30.exit4.i10
  %587 = sub i32 %423, %484
  br label %Handler_0x1a30.exit5.i11

588:                                              ; preds = %Handler_0x1a30.exit4.i10
  %589 = and i32 %484, %423
  br label %Handler_0x1a30.exit5.i11

590:                                              ; preds = %Handler_0x1a30.exit4.i10
  %591 = or i32 %484, %423
  br label %Handler_0x1a30.exit5.i11

592:                                              ; preds = %Handler_0x1a30.exit4.i10
  %593 = xor i32 %484, %423
  br label %Handler_0x1a30.exit5.i11

594:                                              ; preds = %Handler_0x1a30.exit4.i10
  %595 = and i32 %423, 65535
  %596 = xor i32 %595, 65535
  br label %Handler_0x1a30.exit5.i11

597:                                              ; preds = %Handler_0x1a30.exit4.i10
  %598 = and i32 %484, 15
  %599 = trunc nuw nsw i32 %598 to i8
  switch i8 %599, label %600 [
    i8 0, label %Handler_0x1a30.exit5.i11
    i8 1, label %605
  ]

600:                                              ; preds = %597
  %601 = add nsw i32 %598, -1
  %602 = zext nneg i32 %601 to i64
  %603 = shl nuw nsw i64 %580, %602
  %604 = trunc i64 %603 to i32
  br label %605

605:                                              ; preds = %600, %597
  %606 = phi i32 [ %604, %600 ], [ %423, %597 ]
  %607 = shl i32 %606, 1
  br label %Handler_0x1a30.exit5.i11

608:                                              ; preds = %Handler_0x1a30.exit4.i10
  %609 = and i32 %484, 15
  %610 = trunc nuw nsw i32 %609 to i8
  switch i8 %610, label %613 [
    i8 0, label %Handler_0x1a30.exit5.i11
    i8 1, label %611
  ]

611:                                              ; preds = %608
  %612 = lshr i32 %423, 1
  br label %Handler_0x1a30.exit5.i11

613:                                              ; preds = %608
  %614 = add nsw i32 %609, -1
  %615 = zext nneg i32 %614 to i64
  %616 = lshr i64 %580, %615
  %617 = lshr i64 %616, 1
  %618 = trunc nuw nsw i64 %617 to i32
  br label %Handler_0x1a30.exit5.i11

619:                                              ; preds = %Handler_0x1a30.exit4.i10
  unreachable

Handler_0x1a30.exit5.i11:                         ; preds = %613, %611, %608, %605, %597, %594, %592, %590, %588, %586, %584
  %620 = phi i32 [ %612, %611 ], [ %585, %584 ], [ %587, %586 ], [ %589, %588 ], [ %591, %590 ], [ %593, %592 ], [ %596, %594 ], [ %423, %597 ], [ %607, %605 ], [ %423, %608 ], [ %618, %613 ]
  store i32 %620, ptr %188, align 1
  %621 = load i64, ptr %391, align 1
  %622 = load i32, ptr %395, align 1
  %623 = zext i32 %622 to i64
  %624 = load i32, ptr %396, align 1
  %625 = trunc i32 %624 to i8
  %626 = getelementptr i8, ptr %4, i64 %621
  %627 = getelementptr i8, ptr %626, i64 %623
  store i8 %625, ptr %627, align 1
  %628 = load i64, ptr %397, align 1
  %629 = load i32, ptr %398, align 1
  %630 = trunc i32 %629 to i16
  %631 = getelementptr inbounds nuw i8, ptr %4, i64 %628
  store i16 %630, ptr %631, align 1
  %632 = load i16, ptr %430, align 1
  %633 = zext i16 %632 to i32
  store i32 %633, ptr %5, align 1
  store i32 66, ptr %6, align 1
  %634 = zext i32 %472 to i64
  switch i64 %435, label %670 [
    i64 0, label %635
    i64 1, label %637
    i64 2, label %639
    i64 3, label %641
    i64 4, label %643
    i64 5, label %645
    i64 6, label %648
    i64 7, label %659
  ]

635:                                              ; preds = %Handler_0x1a30.exit5.i11
  %636 = add i32 %472, %428
  br label %Handler_0x1a30.exit6.i

637:                                              ; preds = %Handler_0x1a30.exit5.i11
  %638 = sub i32 %472, %428
  br label %Handler_0x1a30.exit6.i

639:                                              ; preds = %Handler_0x1a30.exit5.i11
  %640 = and i32 %472, %428
  br label %Handler_0x1a30.exit6.i

641:                                              ; preds = %Handler_0x1a30.exit5.i11
  %642 = or i32 %472, %428
  br label %Handler_0x1a30.exit6.i

643:                                              ; preds = %Handler_0x1a30.exit5.i11
  %644 = xor i32 %472, %428
  br label %Handler_0x1a30.exit6.i

645:                                              ; preds = %Handler_0x1a30.exit5.i11
  %646 = and i32 %472, 65535
  %647 = xor i32 %646, 65535
  br label %Handler_0x1a30.exit6.i

648:                                              ; preds = %Handler_0x1a30.exit5.i11
  %649 = and i32 %428, 15
  %650 = trunc nuw nsw i32 %649 to i8
  switch i8 %650, label %651 [
    i8 0, label %Handler_0x1a30.exit6.i
    i8 1, label %656
  ]

651:                                              ; preds = %648
  %652 = add nsw i32 %649, -1
  %653 = zext nneg i32 %652 to i64
  %654 = shl nuw nsw i64 %634, %653
  %655 = trunc i64 %654 to i32
  br label %656

656:                                              ; preds = %651, %648
  %657 = phi i32 [ %655, %651 ], [ %472, %648 ]
  %658 = shl i32 %657, 1
  br label %Handler_0x1a30.exit6.i

659:                                              ; preds = %Handler_0x1a30.exit5.i11
  %660 = and i32 %428, 15
  %661 = trunc nuw nsw i32 %660 to i8
  switch i8 %661, label %664 [
    i8 0, label %Handler_0x1a30.exit6.i
    i8 1, label %662
  ]

662:                                              ; preds = %659
  %663 = lshr i32 %472, 1
  br label %Handler_0x1a30.exit6.i

664:                                              ; preds = %659
  %665 = add nsw i32 %660, -1
  %666 = zext nneg i32 %665 to i64
  %667 = lshr i64 %634, %666
  %668 = lshr i64 %667, 1
  %669 = trunc nuw nsw i64 %668 to i32
  br label %Handler_0x1a30.exit6.i

670:                                              ; preds = %Handler_0x1a30.exit5.i11
  unreachable

Handler_0x1a30.exit6.i:                           ; preds = %664, %662, %659, %656, %648, %645, %643, %641, %639, %637, %635
  %671 = phi i32 [ %663, %662 ], [ %636, %635 ], [ %638, %637 ], [ %640, %639 ], [ %642, %641 ], [ %644, %643 ], [ %647, %645 ], [ %472, %648 ], [ %658, %656 ], [ %472, %659 ], [ %669, %664 ]
  store i32 %671, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %672 = icmp ult i32 %425, %424
  br i1 %672, label %__block_stub_0.22.exit, label %inst_0x1dba.i7.i

inst_0x1dba.i7.i:                                 ; preds = %Handler_0x1a30.exit6.i
  tail call void @exit(i32 1) #3
  unreachable

__block_stub_0.22.exit:                           ; preds = %Handler_0x1a30.exit6.i
  %673 = load i64, ptr %61, align 1
  %674 = load i32, ptr %63, align 1
  %675 = trunc i32 %674 to i16
  %676 = getelementptr inbounds nuw i8, ptr %4, i64 %673
  store i16 %675, ptr %676, align 1
  store i16 12, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 14, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 66, ptr inttoptr (i64 99656 to ptr), align 2
  store i16 2, ptr inttoptr (i64 99660 to ptr), align 2
  store i16 81, ptr inttoptr (i64 99664 to ptr), align 2
  %677 = load i16, ptr %430, align 1
  %678 = zext i16 %677 to i32
  store i32 %678, ptr %5, align 1
  store i32 2, ptr %6, align 1
  %679 = zext i32 %671 to i64
  switch i64 %435, label %715 [
    i64 0, label %680
    i64 1, label %682
    i64 2, label %684
    i64 3, label %686
    i64 4, label %688
    i64 5, label %690
    i64 6, label %693
    i64 7, label %704
  ]

680:                                              ; preds = %__block_stub_0.22.exit
  %681 = add i32 %671, %428
  br label %Handler_0x1d90.exit.i15

682:                                              ; preds = %__block_stub_0.22.exit
  %683 = sub i32 %671, %428
  br label %Handler_0x1d90.exit.i15

684:                                              ; preds = %__block_stub_0.22.exit
  %685 = and i32 %671, %428
  br label %Handler_0x1d90.exit.i15

686:                                              ; preds = %__block_stub_0.22.exit
  %687 = or i32 %671, %428
  br label %Handler_0x1d90.exit.i15

688:                                              ; preds = %__block_stub_0.22.exit
  %689 = xor i32 %671, %428
  br label %Handler_0x1d90.exit.i15

690:                                              ; preds = %__block_stub_0.22.exit
  %691 = and i32 %671, 65535
  %692 = xor i32 %691, 65535
  br label %Handler_0x1d90.exit.i15

693:                                              ; preds = %__block_stub_0.22.exit
  %694 = and i32 %428, 15
  %695 = trunc nuw nsw i32 %694 to i8
  switch i8 %695, label %696 [
    i8 0, label %Handler_0x1d90.exit.i15
    i8 1, label %701
  ]

696:                                              ; preds = %693
  %697 = add nsw i32 %694, -1
  %698 = zext nneg i32 %697 to i64
  %699 = shl nuw nsw i64 %679, %698
  %700 = trunc i64 %699 to i32
  br label %701

701:                                              ; preds = %696, %693
  %702 = phi i32 [ %700, %696 ], [ %671, %693 ]
  %703 = shl i32 %702, 1
  br label %Handler_0x1d90.exit.i15

704:                                              ; preds = %__block_stub_0.22.exit
  %705 = and i32 %428, 15
  %706 = trunc nuw nsw i32 %705 to i8
  switch i8 %706, label %709 [
    i8 0, label %Handler_0x1d90.exit.i15
    i8 1, label %707
  ]

707:                                              ; preds = %704
  %708 = lshr i32 %671, 1
  br label %Handler_0x1d90.exit.i15

709:                                              ; preds = %704
  %710 = add nsw i32 %705, -1
  %711 = zext nneg i32 %710 to i64
  %712 = lshr i64 %679, %711
  %713 = lshr i64 %712, 1
  %714 = trunc nuw nsw i64 %713 to i32
  br label %Handler_0x1d90.exit.i15

715:                                              ; preds = %__block_stub_0.22.exit
  unreachable

Handler_0x1d90.exit.i15:                          ; preds = %709, %707, %704, %701, %693, %690, %688, %686, %684, %682, %680
  %716 = phi i32 [ %708, %707 ], [ %681, %680 ], [ %683, %682 ], [ %685, %684 ], [ %687, %686 ], [ %689, %688 ], [ %692, %690 ], [ %671, %693 ], [ %703, %701 ], [ %671, %704 ], [ %714, %709 ]
  store i32 %716, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %717 = load i64, ptr %61, align 1
  %718 = load i32, ptr %63, align 1
  %719 = trunc i32 %718 to i16
  %720 = getelementptr inbounds nuw i8, ptr %4, i64 %717
  store i16 %719, ptr %720, align 1
  %721 = load i16, ptr %399, align 1
  %722 = zext i16 %721 to i32
  %723 = load i16, ptr %481, align 1
  %724 = zext i16 %723 to i32
  store i32 %724, ptr %385, align 1
  switch i64 %489, label %760 [
    i64 0, label %725
    i64 1, label %727
    i64 2, label %729
    i64 3, label %731
    i64 4, label %733
    i64 5, label %735
    i64 6, label %738
    i64 7, label %749
  ]

725:                                              ; preds = %Handler_0x1d90.exit.i15
  %726 = add i32 %620, %526
  br label %Handler_0x1d90.exit3.i17

727:                                              ; preds = %Handler_0x1d90.exit.i15
  %728 = sub i32 %526, %620
  br label %Handler_0x1d90.exit3.i17

729:                                              ; preds = %Handler_0x1d90.exit.i15
  %730 = and i32 %620, %526
  br label %Handler_0x1d90.exit3.i17

731:                                              ; preds = %Handler_0x1d90.exit.i15
  %732 = or i32 %620, %526
  br label %Handler_0x1d90.exit3.i17

733:                                              ; preds = %Handler_0x1d90.exit.i15
  %734 = xor i32 %620, %526
  br label %Handler_0x1d90.exit3.i17

735:                                              ; preds = %Handler_0x1d90.exit.i15
  %736 = and i32 %526, 65535
  %737 = xor i32 %736, 65535
  br label %Handler_0x1d90.exit3.i17

738:                                              ; preds = %Handler_0x1d90.exit.i15
  %739 = and i32 %620, 15
  %740 = trunc nuw nsw i32 %739 to i8
  switch i8 %740, label %741 [
    i8 0, label %Handler_0x1d90.exit3.i17
    i8 1, label %746
  ]

741:                                              ; preds = %738
  %742 = add nsw i32 %739, -1
  %743 = zext nneg i32 %742 to i64
  %744 = shl nuw nsw i64 %542, %743
  %745 = trunc i64 %744 to i32
  br label %746

746:                                              ; preds = %741, %738
  %747 = phi i32 [ %745, %741 ], [ %526, %738 ]
  %748 = shl i32 %747, 1
  br label %Handler_0x1d90.exit3.i17

749:                                              ; preds = %Handler_0x1d90.exit.i15
  %750 = and i32 %620, 15
  %751 = trunc nuw nsw i32 %750 to i8
  switch i8 %751, label %754 [
    i8 0, label %Handler_0x1d90.exit3.i17
    i8 1, label %752
  ]

752:                                              ; preds = %749
  %753 = lshr i32 %526, 1
  br label %Handler_0x1d90.exit3.i17

754:                                              ; preds = %749
  %755 = add nsw i32 %750, -1
  %756 = zext nneg i32 %755 to i64
  %757 = lshr i64 %542, %756
  %758 = lshr i64 %757, 1
  %759 = trunc nuw nsw i64 %758 to i32
  br label %Handler_0x1d90.exit3.i17

760:                                              ; preds = %Handler_0x1d90.exit.i15
  unreachable

Handler_0x1d90.exit3.i17:                         ; preds = %754, %752, %749, %746, %738, %735, %733, %731, %729, %727, %725
  %761 = phi i32 [ %753, %752 ], [ %726, %725 ], [ %728, %727 ], [ %730, %729 ], [ %732, %731 ], [ %734, %733 ], [ %737, %735 ], [ %526, %738 ], [ %748, %746 ], [ %526, %749 ], [ %759, %754 ]
  store i32 %761, ptr %386, align 1
  store i32 %528, ptr %388, align 1
  %762 = load i64, ptr %391, align 1
  %763 = load i32, ptr %392, align 1
  %764 = zext i32 %763 to i64
  %765 = load i32, ptr %393, align 1
  %766 = trunc i32 %765 to i8
  %767 = getelementptr i8, ptr %4, i64 %762
  %768 = getelementptr i8, ptr %767, i64 %764
  store i8 %766, ptr %768, align 1
  %769 = zext i32 %761 to i64
  switch i64 %435, label %805 [
    i64 0, label %770
    i64 1, label %772
    i64 2, label %774
    i64 3, label %776
    i64 4, label %778
    i64 5, label %780
    i64 6, label %783
    i64 7, label %794
  ]

770:                                              ; preds = %Handler_0x1d90.exit3.i17
  %771 = add i32 %761, %620
  br label %Handler_0x1a30.exit4.i18

772:                                              ; preds = %Handler_0x1d90.exit3.i17
  %773 = sub i32 %761, %620
  br label %Handler_0x1a30.exit4.i18

774:                                              ; preds = %Handler_0x1d90.exit3.i17
  %775 = and i32 %761, %620
  br label %Handler_0x1a30.exit4.i18

776:                                              ; preds = %Handler_0x1d90.exit3.i17
  %777 = or i32 %761, %620
  br label %Handler_0x1a30.exit4.i18

778:                                              ; preds = %Handler_0x1d90.exit3.i17
  %779 = xor i32 %761, %620
  br label %Handler_0x1a30.exit4.i18

780:                                              ; preds = %Handler_0x1d90.exit3.i17
  %781 = and i32 %761, 65535
  %782 = xor i32 %781, 65535
  br label %Handler_0x1a30.exit4.i18

783:                                              ; preds = %Handler_0x1d90.exit3.i17
  %784 = and i32 %620, 15
  %785 = trunc nuw nsw i32 %784 to i8
  switch i8 %785, label %786 [
    i8 0, label %Handler_0x1a30.exit4.i18
    i8 1, label %791
  ]

786:                                              ; preds = %783
  %787 = add nsw i32 %784, -1
  %788 = zext nneg i32 %787 to i64
  %789 = shl nuw nsw i64 %769, %788
  %790 = trunc i64 %789 to i32
  br label %791

791:                                              ; preds = %786, %783
  %792 = phi i32 [ %790, %786 ], [ %761, %783 ]
  %793 = shl i32 %792, 1
  br label %Handler_0x1a30.exit4.i18

794:                                              ; preds = %Handler_0x1d90.exit3.i17
  %795 = and i32 %620, 15
  %796 = trunc nuw nsw i32 %795 to i8
  switch i8 %796, label %799 [
    i8 0, label %Handler_0x1a30.exit4.i18
    i8 1, label %797
  ]

797:                                              ; preds = %794
  %798 = lshr i32 %761, 1
  br label %Handler_0x1a30.exit4.i18

799:                                              ; preds = %794
  %800 = add nsw i32 %795, -1
  %801 = zext nneg i32 %800 to i64
  %802 = lshr i64 %769, %801
  %803 = lshr i64 %802, 1
  %804 = trunc nuw nsw i64 %803 to i32
  br label %Handler_0x1a30.exit4.i18

805:                                              ; preds = %Handler_0x1d90.exit3.i17
  unreachable

Handler_0x1a30.exit4.i18:                         ; preds = %799, %797, %794, %791, %783, %780, %778, %776, %774, %772, %770
  %806 = phi i32 [ %798, %797 ], [ %771, %770 ], [ %773, %772 ], [ %775, %774 ], [ %777, %776 ], [ %779, %778 ], [ %782, %780 ], [ %761, %783 ], [ %793, %791 ], [ %761, %794 ], [ %804, %799 ]
  store i32 %806, ptr %228, align 1
  store i32 8, ptr %187, align 1
  switch i64 %583, label %842 [
    i64 0, label %807
    i64 1, label %809
    i64 2, label %811
    i64 3, label %813
    i64 4, label %815
    i64 5, label %817
    i64 6, label %820
    i64 7, label %831
  ]

807:                                              ; preds = %Handler_0x1a30.exit4.i18
  %808 = add i32 %620, %423
  br label %__block_stub_0.12.exit

809:                                              ; preds = %Handler_0x1a30.exit4.i18
  %810 = sub i32 %423, %620
  br label %__block_stub_0.12.exit

811:                                              ; preds = %Handler_0x1a30.exit4.i18
  %812 = and i32 %620, %423
  br label %__block_stub_0.12.exit

813:                                              ; preds = %Handler_0x1a30.exit4.i18
  %814 = or i32 %620, %423
  br label %__block_stub_0.12.exit

815:                                              ; preds = %Handler_0x1a30.exit4.i18
  %816 = xor i32 %620, %423
  br label %__block_stub_0.12.exit

817:                                              ; preds = %Handler_0x1a30.exit4.i18
  %818 = and i32 %423, 65535
  %819 = xor i32 %818, 65535
  br label %__block_stub_0.12.exit

820:                                              ; preds = %Handler_0x1a30.exit4.i18
  %821 = and i32 %620, 15
  %822 = trunc nuw nsw i32 %821 to i8
  switch i8 %822, label %823 [
    i8 0, label %__block_stub_0.12.exit
    i8 1, label %828
  ]

823:                                              ; preds = %820
  %824 = add nsw i32 %821, -1
  %825 = zext nneg i32 %824 to i64
  %826 = shl nuw nsw i64 %580, %825
  %827 = trunc i64 %826 to i32
  br label %828

828:                                              ; preds = %823, %820
  %829 = phi i32 [ %827, %823 ], [ %423, %820 ]
  %830 = shl i32 %829, 1
  br label %__block_stub_0.12.exit

831:                                              ; preds = %Handler_0x1a30.exit4.i18
  %832 = and i32 %620, 15
  %833 = trunc nuw nsw i32 %832 to i8
  switch i8 %833, label %836 [
    i8 0, label %__block_stub_0.12.exit
    i8 1, label %834
  ]

834:                                              ; preds = %831
  %835 = lshr i32 %423, 1
  br label %__block_stub_0.12.exit

836:                                              ; preds = %831
  %837 = add nsw i32 %832, -1
  %838 = zext nneg i32 %837 to i64
  %839 = lshr i64 %580, %838
  %840 = lshr i64 %839, 1
  %841 = trunc nuw nsw i64 %840 to i32
  br label %__block_stub_0.12.exit

842:                                              ; preds = %Handler_0x1a30.exit4.i18
  unreachable

__block_stub_0.12.exit:                           ; preds = %836, %834, %831, %828, %820, %817, %815, %813, %811, %809, %807
  %843 = phi i32 [ %835, %834 ], [ %808, %807 ], [ %810, %809 ], [ %812, %811 ], [ %814, %813 ], [ %816, %815 ], [ %819, %817 ], [ %423, %820 ], [ %830, %828 ], [ %423, %831 ], [ %841, %836 ]
  store i32 %843, ptr %188, align 1
  %844 = load i64, ptr %391, align 1
  %845 = load i32, ptr %395, align 1
  %846 = zext i32 %845 to i64
  %847 = load i32, ptr %396, align 1
  %848 = trunc i32 %847 to i8
  %849 = getelementptr i8, ptr %4, i64 %844
  %850 = getelementptr i8, ptr %849, i64 %846
  store i8 %848, ptr %850, align 1
  %851 = load i64, ptr %397, align 1
  %852 = load i32, ptr %398, align 1
  %853 = trunc i32 %852 to i16
  %854 = getelementptr inbounds nuw i8, ptr %4, i64 %851
  store i16 %853, ptr %854, align 1
  %855 = load i16, ptr %430, align 1
  %856 = zext i16 %855 to i32
  store i32 %856, ptr %5, align 1
  %857 = zext i32 %716 to i64
  switch i64 %435, label %898 [
    i64 0, label %899
    i64 1, label %910
    i64 2, label %921
    i64 3, label %931
    i64 4, label %941
    i64 5, label %950
    i64 6, label %858
    i64 7, label %878
  ]

858:                                              ; preds = %__block_stub_0.12.exit
  %859 = and i32 %428, 15
  %860 = trunc nuw nsw i32 %859 to i8
  switch i8 %860, label %960 [
    i8 0, label %.thread218
    i8 1, label %.thread220
  ]

.thread220:                                       ; preds = %858
  %861 = shl i32 %716, 1
  %862 = load i64, ptr %61, align 1
  %863 = load i32, ptr %63, align 1
  %864 = trunc i32 %863 to i16
  %865 = getelementptr inbounds nuw i8, ptr %4, i64 %862
  store i16 %864, ptr %865, align 1
  %866 = load i16, ptr %400, align 1
  %867 = load i32, ptr %71, align 1
  %868 = load i16, ptr %430, align 1
  %869 = zext i16 %868 to i32
  store i32 %869, ptr %5, align 1
  br label %975

.thread218:                                       ; preds = %858
  %870 = load i64, ptr %61, align 1
  %871 = load i32, ptr %63, align 1
  %872 = trunc i32 %871 to i16
  %873 = getelementptr inbounds nuw i8, ptr %4, i64 %870
  store i16 %872, ptr %873, align 1
  %874 = load i16, ptr %400, align 1
  %875 = load i32, ptr %71, align 1
  %876 = load i16, ptr %430, align 1
  %877 = zext i16 %876 to i32
  store i32 %877, ptr %5, align 1
  br label %Handler_0x1d90.exit.i26

878:                                              ; preds = %__block_stub_0.12.exit
  %879 = and i32 %428, 15
  %880 = trunc nuw nsw i32 %879 to i8
  switch i8 %880, label %980 [
    i8 0, label %.thread221
    i8 1, label %.thread223
  ]

.thread221:                                       ; preds = %878
  %881 = load i64, ptr %61, align 1
  %882 = load i32, ptr %63, align 1
  %883 = trunc i32 %882 to i16
  %884 = getelementptr inbounds nuw i8, ptr %4, i64 %881
  store i16 %883, ptr %884, align 1
  %885 = load i16, ptr %400, align 1
  %886 = load i32, ptr %71, align 1
  %887 = load i16, ptr %430, align 1
  %888 = zext i16 %887 to i32
  store i32 %888, ptr %5, align 1
  br label %Handler_0x1d90.exit.i26

.thread223:                                       ; preds = %878
  %889 = lshr i32 %716, 2
  %890 = load i64, ptr %61, align 1
  %891 = load i32, ptr %63, align 1
  %892 = trunc i32 %891 to i16
  %893 = getelementptr inbounds nuw i8, ptr %4, i64 %890
  store i16 %892, ptr %893, align 1
  %894 = load i16, ptr %400, align 1
  %895 = load i32, ptr %71, align 1
  %896 = load i16, ptr %430, align 1
  %897 = zext i16 %896 to i32
  store i32 %897, ptr %5, align 1
  br label %Handler_0x1d90.exit.i26

898:                                              ; preds = %__block_stub_0.12.exit
  unreachable

899:                                              ; preds = %__block_stub_0.12.exit
  %900 = load i64, ptr %61, align 1
  %901 = load i32, ptr %63, align 1
  %902 = trunc i32 %901 to i16
  %903 = getelementptr inbounds nuw i8, ptr %4, i64 %900
  store i16 %902, ptr %903, align 1
  %904 = load i16, ptr %400, align 1
  %905 = load i32, ptr %71, align 1
  %906 = load i16, ptr %430, align 1
  %907 = zext i16 %906 to i32
  store i32 %907, ptr %5, align 1
  %908 = shl i32 %428, 1
  %909 = add i32 %716, %908
  br label %Handler_0x1d90.exit.i26

910:                                              ; preds = %__block_stub_0.12.exit
  %911 = load i64, ptr %61, align 1
  %912 = load i32, ptr %63, align 1
  %913 = trunc i32 %912 to i16
  %914 = getelementptr inbounds nuw i8, ptr %4, i64 %911
  store i16 %913, ptr %914, align 1
  %915 = load i16, ptr %400, align 1
  %916 = load i32, ptr %71, align 1
  %917 = load i16, ptr %430, align 1
  %918 = zext i16 %917 to i32
  store i32 %918, ptr %5, align 1
  %919 = shl i32 %428, 1
  %920 = sub i32 %716, %919
  br label %Handler_0x1d90.exit.i26

921:                                              ; preds = %__block_stub_0.12.exit
  %922 = and i32 %716, %428
  %923 = load i64, ptr %61, align 1
  %924 = load i32, ptr %63, align 1
  %925 = trunc i32 %924 to i16
  %926 = getelementptr inbounds nuw i8, ptr %4, i64 %923
  store i16 %925, ptr %926, align 1
  %927 = load i16, ptr %400, align 1
  %928 = load i32, ptr %71, align 1
  %929 = load i16, ptr %430, align 1
  %930 = zext i16 %929 to i32
  store i32 %930, ptr %5, align 1
  br label %Handler_0x1d90.exit.i26

931:                                              ; preds = %__block_stub_0.12.exit
  %932 = or i32 %716, %428
  %933 = load i64, ptr %61, align 1
  %934 = load i32, ptr %63, align 1
  %935 = trunc i32 %934 to i16
  %936 = getelementptr inbounds nuw i8, ptr %4, i64 %933
  store i16 %935, ptr %936, align 1
  %937 = load i16, ptr %400, align 1
  %938 = load i32, ptr %71, align 1
  %939 = load i16, ptr %430, align 1
  %940 = zext i16 %939 to i32
  store i32 %940, ptr %5, align 1
  br label %Handler_0x1d90.exit.i26

941:                                              ; preds = %__block_stub_0.12.exit
  %942 = load i64, ptr %61, align 1
  %943 = load i32, ptr %63, align 1
  %944 = trunc i32 %943 to i16
  %945 = getelementptr inbounds nuw i8, ptr %4, i64 %942
  store i16 %944, ptr %945, align 1
  %946 = load i16, ptr %400, align 1
  %947 = load i32, ptr %71, align 1
  %948 = load i16, ptr %430, align 1
  %949 = zext i16 %948 to i32
  store i32 %949, ptr %5, align 1
  br label %Handler_0x1d90.exit.i26

950:                                              ; preds = %__block_stub_0.12.exit
  %951 = and i32 %716, 65535
  %952 = load i64, ptr %61, align 1
  %953 = load i32, ptr %63, align 1
  %954 = trunc i32 %953 to i16
  %955 = getelementptr inbounds nuw i8, ptr %4, i64 %952
  store i16 %954, ptr %955, align 1
  %956 = load i16, ptr %400, align 1
  %957 = load i32, ptr %71, align 1
  %958 = load i16, ptr %430, align 1
  %959 = zext i16 %958 to i32
  store i32 %959, ptr %5, align 1
  br label %Handler_0x1d90.exit.i26

960:                                              ; preds = %858
  %961 = add nsw i32 %859, -1
  %962 = zext nneg i32 %961 to i64
  %963 = shl nuw nsw i64 %857, %962
  %964 = shl nuw i64 %963, 1
  %965 = load i64, ptr %61, align 1
  %966 = load i32, ptr %63, align 1
  %967 = trunc i32 %966 to i16
  %968 = getelementptr inbounds nuw i8, ptr %4, i64 %965
  store i16 %967, ptr %968, align 1
  %969 = load i16, ptr %400, align 1
  %970 = load i32, ptr %71, align 1
  %971 = load i16, ptr %430, align 1
  %972 = zext i16 %971 to i32
  store i32 %972, ptr %5, align 1
  %973 = shl i64 %964, %962
  %974 = trunc i64 %973 to i32
  br label %975

975:                                              ; preds = %960, %.thread220
  %976 = phi i32 [ %970, %960 ], [ %867, %.thread220 ]
  %977 = phi i16 [ %969, %960 ], [ %866, %.thread220 ]
  %978 = phi i32 [ %974, %960 ], [ %861, %.thread220 ]
  %979 = shl i32 %978, 1
  br label %Handler_0x1d90.exit.i26

980:                                              ; preds = %878
  %981 = add nsw i32 %879, -1
  %982 = zext nneg i32 %981 to i64
  %983 = lshr i64 %857, %982
  %984 = lshr i64 %983, 1
  %985 = load i64, ptr %61, align 1
  %986 = load i32, ptr %63, align 1
  %987 = trunc i32 %986 to i16
  %988 = getelementptr inbounds nuw i8, ptr %4, i64 %985
  store i16 %987, ptr %988, align 1
  %989 = load i16, ptr %400, align 1
  %990 = load i32, ptr %71, align 1
  %991 = load i16, ptr %430, align 1
  %992 = zext i16 %991 to i32
  store i32 %992, ptr %5, align 1
  %993 = lshr i64 %984, %982
  %994 = lshr i64 %993, 1
  %995 = trunc nuw nsw i64 %994 to i32
  br label %Handler_0x1d90.exit.i26

Handler_0x1d90.exit.i26:                          ; preds = %980, %975, %950, %941, %931, %921, %910, %899, %.thread223, %.thread221, %.thread218
  %996 = phi i32 [ %895, %.thread223 ], [ %905, %899 ], [ %916, %910 ], [ %928, %921 ], [ %938, %931 ], [ %947, %941 ], [ %957, %950 ], [ %886, %.thread221 ], [ %976, %975 ], [ %875, %.thread218 ], [ %990, %980 ]
  %997 = phi i16 [ %894, %.thread223 ], [ %904, %899 ], [ %915, %910 ], [ %927, %921 ], [ %937, %931 ], [ %946, %941 ], [ %956, %950 ], [ %885, %.thread221 ], [ %977, %975 ], [ %874, %.thread218 ], [ %989, %980 ]
  %998 = phi i32 [ %889, %.thread223 ], [ %909, %899 ], [ %920, %910 ], [ %922, %921 ], [ %932, %931 ], [ %716, %941 ], [ %951, %950 ], [ %716, %.thread221 ], [ %979, %975 ], [ %716, %.thread218 ], [ %995, %980 ]
  %999 = zext i16 %997 to i32
  %1000 = trunc i32 %996 to i16
  %1001 = load i64, ptr %61, align 1
  %1002 = load i32, ptr %63, align 1
  %1003 = trunc i32 %1002 to i16
  %1004 = getelementptr inbounds nuw i8, ptr %4, i64 %1001
  store i16 %1003, ptr %1004, align 1
  %1005 = load i32, ptr %124, align 1
  %1006 = and i32 %1005, 255
  %1007 = load i32, ptr %127, align 1
  %1008 = load i64, ptr %236, align 1
  %1009 = add i64 %1008, -6368
  %1010 = tail call i64 @llvm.fshl.i64(i64 %1009, i64 %1009, i64 60)
  switch i64 %1010, label %1046 [
    i64 0, label %1011
    i64 1, label %1013
    i64 2, label %1015
    i64 3, label %1017
    i64 4, label %1019
    i64 5, label %1021
    i64 6, label %1024
    i64 7, label %1035
  ]

1011:                                             ; preds = %Handler_0x1d90.exit.i26
  %1012 = add i32 %1007, %423
  br label %__block_stub_0.10.exit

1013:                                             ; preds = %Handler_0x1d90.exit.i26
  %1014 = sub i32 %423, %1007
  br label %__block_stub_0.10.exit

1015:                                             ; preds = %Handler_0x1d90.exit.i26
  %1016 = and i32 %1007, %423
  br label %__block_stub_0.10.exit

1017:                                             ; preds = %Handler_0x1d90.exit.i26
  %1018 = or i32 %1007, %423
  br label %__block_stub_0.10.exit

1019:                                             ; preds = %Handler_0x1d90.exit.i26
  %1020 = xor i32 %1007, %423
  br label %__block_stub_0.10.exit

1021:                                             ; preds = %Handler_0x1d90.exit.i26
  %1022 = and i32 %423, 65535
  %1023 = xor i32 %1022, 65535
  br label %__block_stub_0.10.exit

1024:                                             ; preds = %Handler_0x1d90.exit.i26
  %1025 = and i32 %1007, 15
  %1026 = trunc nuw nsw i32 %1025 to i8
  switch i8 %1026, label %1027 [
    i8 0, label %__block_stub_0.10.exit
    i8 1, label %1032
  ]

1027:                                             ; preds = %1024
  %1028 = add nsw i32 %1025, -1
  %1029 = zext nneg i32 %1028 to i64
  %1030 = shl nuw nsw i64 %580, %1029
  %1031 = trunc i64 %1030 to i32
  br label %1032

1032:                                             ; preds = %1027, %1024
  %1033 = phi i32 [ %1031, %1027 ], [ %423, %1024 ]
  %1034 = shl i32 %1033, 1
  br label %__block_stub_0.10.exit

1035:                                             ; preds = %Handler_0x1d90.exit.i26
  %1036 = and i32 %1007, 15
  %1037 = trunc nuw nsw i32 %1036 to i8
  switch i8 %1037, label %1040 [
    i8 0, label %__block_stub_0.10.exit
    i8 1, label %1038
  ]

1038:                                             ; preds = %1035
  %1039 = lshr i32 %423, 1
  br label %__block_stub_0.10.exit

1040:                                             ; preds = %1035
  %1041 = add nsw i32 %1036, -1
  %1042 = zext nneg i32 %1041 to i64
  %1043 = lshr i64 %580, %1042
  %1044 = lshr i64 %1043, 1
  %1045 = trunc nuw nsw i64 %1044 to i32
  br label %__block_stub_0.10.exit

1046:                                             ; preds = %Handler_0x1d90.exit.i26
  unreachable

__block_stub_0.10.exit:                           ; preds = %1040, %1038, %1035, %1032, %1024, %1021, %1019, %1017, %1015, %1013, %1011
  %1047 = phi i32 [ %1039, %1038 ], [ %1012, %1011 ], [ %1014, %1013 ], [ %1016, %1015 ], [ %1018, %1017 ], [ %1020, %1019 ], [ %1023, %1021 ], [ %423, %1024 ], [ %1034, %1032 ], [ %423, %1035 ], [ %1045, %1040 ]
  %1048 = load i32, ptr %402, align 1
  %1049 = lshr i32 %1048, 15
  %1050 = trunc i32 %1049 to i8
  %1051 = and i8 %1050, 1
  %1052 = lshr i32 %1048, 16
  %1053 = trunc i32 %1052 to i8
  %1054 = and i8 %1053, 1
  store i16 %1000, ptr %401, align 1
  %1055 = load i16, ptr %430, align 1
  %1056 = zext i16 %1055 to i32
  store i32 %1056, ptr %5, align 1
  %1057 = zext i32 %998 to i64
  switch i64 %435, label %1093 [
    i64 0, label %1058
    i64 1, label %1060
    i64 2, label %1062
    i64 3, label %1064
    i64 4, label %1066
    i64 5, label %1068
    i64 6, label %1071
    i64 7, label %1082
  ]

1058:                                             ; preds = %__block_stub_0.10.exit
  %1059 = add i32 %998, %428
  br label %Handler_0x1d90.exit.i30

1060:                                             ; preds = %__block_stub_0.10.exit
  %1061 = sub i32 %998, %428
  br label %Handler_0x1d90.exit.i30

1062:                                             ; preds = %__block_stub_0.10.exit
  %1063 = and i32 %998, %428
  br label %Handler_0x1d90.exit.i30

1064:                                             ; preds = %__block_stub_0.10.exit
  %1065 = or i32 %998, %428
  br label %Handler_0x1d90.exit.i30

1066:                                             ; preds = %__block_stub_0.10.exit
  %1067 = xor i32 %998, %428
  br label %Handler_0x1d90.exit.i30

1068:                                             ; preds = %__block_stub_0.10.exit
  %1069 = and i32 %998, 65535
  %1070 = xor i32 %1069, 65535
  br label %Handler_0x1d90.exit.i30

1071:                                             ; preds = %__block_stub_0.10.exit
  %1072 = and i32 %428, 15
  %1073 = trunc nuw nsw i32 %1072 to i8
  switch i8 %1073, label %1074 [
    i8 0, label %Handler_0x1d90.exit.i30
    i8 1, label %1079
  ]

1074:                                             ; preds = %1071
  %1075 = add nsw i32 %1072, -1
  %1076 = zext nneg i32 %1075 to i64
  %1077 = shl nuw nsw i64 %1057, %1076
  %1078 = trunc i64 %1077 to i32
  br label %1079

1079:                                             ; preds = %1074, %1071
  %1080 = phi i32 [ %1078, %1074 ], [ %998, %1071 ]
  %1081 = shl i32 %1080, 1
  br label %Handler_0x1d90.exit.i30

1082:                                             ; preds = %__block_stub_0.10.exit
  %1083 = and i32 %428, 15
  %1084 = trunc nuw nsw i32 %1083 to i8
  switch i8 %1084, label %1087 [
    i8 0, label %Handler_0x1d90.exit.i30
    i8 1, label %1085
  ]

1085:                                             ; preds = %1082
  %1086 = lshr i32 %998, 1
  br label %Handler_0x1d90.exit.i30

1087:                                             ; preds = %1082
  %1088 = add nsw i32 %1083, -1
  %1089 = zext nneg i32 %1088 to i64
  %1090 = lshr i64 %1057, %1089
  %1091 = lshr i64 %1090, 1
  %1092 = trunc nuw nsw i64 %1091 to i32
  br label %Handler_0x1d90.exit.i30

1093:                                             ; preds = %__block_stub_0.10.exit
  unreachable

Handler_0x1d90.exit.i30:                          ; preds = %1087, %1085, %1082, %1079, %1071, %1068, %1066, %1064, %1062, %1060, %1058
  %1094 = phi i32 [ %1086, %1085 ], [ %1059, %1058 ], [ %1061, %1060 ], [ %1063, %1062 ], [ %1065, %1064 ], [ %1067, %1066 ], [ %1070, %1068 ], [ %998, %1071 ], [ %1081, %1079 ], [ %998, %1082 ], [ %1092, %1087 ]
  store i32 %1094, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %1095 = load i64, ptr %61, align 1
  %1096 = load i32, ptr %63, align 1
  %1097 = trunc i32 %1096 to i16
  %1098 = getelementptr inbounds nuw i8, ptr %4, i64 %1095
  store i16 %1097, ptr %1098, align 1
  store i32 0, ptr %67, align 1
  store i32 %999, ptr %122, align 1
  store i32 0, ptr %123, align 1
  store i32 %722, ptr %404, align 1
  store i32 %1006, ptr %124, align 1
  %1099 = zext i32 %1047 to i64
  %1100 = load i64, ptr %405, align 1
  %1101 = add i64 %1100, -6368
  %1102 = tail call i64 @llvm.fshl.i64(i64 %1101, i64 %1101, i64 60)
  switch i64 %1102, label %1138 [
    i64 0, label %1103
    i64 1, label %1105
    i64 2, label %1107
    i64 3, label %1109
    i64 4, label %1111
    i64 5, label %1113
    i64 6, label %1116
    i64 7, label %1127
  ]

1103:                                             ; preds = %Handler_0x1d90.exit.i30
  %1104 = add i32 %1047, %1007
  br label %__block_stub_0.16.exit

1105:                                             ; preds = %Handler_0x1d90.exit.i30
  %1106 = sub i32 %1047, %1007
  br label %__block_stub_0.16.exit

1107:                                             ; preds = %Handler_0x1d90.exit.i30
  %1108 = and i32 %1047, %1007
  br label %__block_stub_0.16.exit

1109:                                             ; preds = %Handler_0x1d90.exit.i30
  %1110 = or i32 %1047, %1007
  br label %__block_stub_0.16.exit

1111:                                             ; preds = %Handler_0x1d90.exit.i30
  %1112 = xor i32 %1047, %1007
  br label %__block_stub_0.16.exit

1113:                                             ; preds = %Handler_0x1d90.exit.i30
  %1114 = and i32 %1047, 65535
  %1115 = xor i32 %1114, 65535
  br label %__block_stub_0.16.exit

1116:                                             ; preds = %Handler_0x1d90.exit.i30
  %1117 = and i32 %1007, 15
  %1118 = trunc nuw nsw i32 %1117 to i8
  switch i8 %1118, label %1119 [
    i8 0, label %__block_stub_0.16.exit
    i8 1, label %1124
  ]

1119:                                             ; preds = %1116
  %1120 = add nsw i32 %1117, -1
  %1121 = zext nneg i32 %1120 to i64
  %1122 = shl nuw nsw i64 %1099, %1121
  %1123 = trunc i64 %1122 to i32
  br label %1124

1124:                                             ; preds = %1119, %1116
  %1125 = phi i32 [ %1123, %1119 ], [ %1047, %1116 ]
  %1126 = shl i32 %1125, 1
  br label %__block_stub_0.16.exit

1127:                                             ; preds = %Handler_0x1d90.exit.i30
  %1128 = and i32 %1007, 15
  %1129 = trunc nuw nsw i32 %1128 to i8
  switch i8 %1129, label %1132 [
    i8 0, label %__block_stub_0.16.exit
    i8 1, label %1130
  ]

1130:                                             ; preds = %1127
  %1131 = lshr i32 %1047, 1
  br label %__block_stub_0.16.exit

1132:                                             ; preds = %1127
  %1133 = add nsw i32 %1128, -1
  %1134 = zext nneg i32 %1133 to i64
  %1135 = lshr i64 %1099, %1134
  %1136 = lshr i64 %1135, 1
  %1137 = trunc nuw nsw i64 %1136 to i32
  br label %__block_stub_0.16.exit

1138:                                             ; preds = %Handler_0x1d90.exit.i30
  unreachable

__block_stub_0.16.exit:                           ; preds = %1132, %1130, %1127, %1124, %1116, %1113, %1111, %1109, %1107, %1105, %1103
  %1139 = phi i32 [ %1131, %1130 ], [ %1104, %1103 ], [ %1106, %1105 ], [ %1108, %1107 ], [ %1110, %1109 ], [ %1112, %1111 ], [ %1115, %1113 ], [ %1047, %1116 ], [ %1126, %1124 ], [ %1047, %1127 ], [ %1137, %1132 ]
  store i32 %1139, ptr %129, align 1
  %1140 = and i32 %1048, 65535
  %1141 = icmp eq i32 %1140, 0
  %1142 = zext i1 %1141 to i8
  store i8 %1142, ptr %328, align 1
  store i8 %1051, ptr %333, align 1
  store i8 %1054, ptr %403, align 1
  store i32 %70, ptr %68, align 1
  store i16 %1000, ptr %337, align 1
  store i16 12, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99656 to ptr), align 2
  store i16 2, ptr inttoptr (i64 99660 to ptr), align 2
  store i16 90, ptr inttoptr (i64 99664 to ptr), align 2
  %1143 = load i64, ptr %0, align 1
  %1144 = getelementptr inbounds nuw i8, ptr %4, i64 %1143
  %1145 = load i16, ptr %1144, align 1
  %1146 = zext i16 %1145 to i32
  store i32 %1146, ptr %5, align 1
  store i32 2, ptr %6, align 1
  %1147 = load i32, ptr %7, align 1
  %1148 = zext i32 %1094 to i64
  %1149 = load i64, ptr %12, align 1
  %1150 = add i64 %1149, -6368
  %1151 = tail call i64 @llvm.fshl.i64(i64 %1150, i64 %1150, i64 60)
  switch i64 %1151, label %1187 [
    i64 0, label %1152
    i64 1, label %1154
    i64 2, label %1156
    i64 3, label %1158
    i64 4, label %1160
    i64 5, label %1162
    i64 6, label %1165
    i64 7, label %1176
  ]

1152:                                             ; preds = %__block_stub_0.16.exit
  %1153 = add i32 %1147, %1094
  br label %Handler_0x1a30.exit.i33

1154:                                             ; preds = %__block_stub_0.16.exit
  %1155 = sub i32 %1094, %1147
  br label %Handler_0x1a30.exit.i33

1156:                                             ; preds = %__block_stub_0.16.exit
  %1157 = and i32 %1147, %1094
  br label %Handler_0x1a30.exit.i33

1158:                                             ; preds = %__block_stub_0.16.exit
  %1159 = or i32 %1147, %1094
  br label %Handler_0x1a30.exit.i33

1160:                                             ; preds = %__block_stub_0.16.exit
  %1161 = xor i32 %1147, %1094
  br label %Handler_0x1a30.exit.i33

1162:                                             ; preds = %__block_stub_0.16.exit
  %1163 = and i32 %1094, 65535
  %1164 = xor i32 %1163, 65535
  br label %Handler_0x1a30.exit.i33

1165:                                             ; preds = %__block_stub_0.16.exit
  %1166 = and i32 %1147, 15
  %1167 = trunc nuw nsw i32 %1166 to i8
  switch i8 %1167, label %1168 [
    i8 0, label %Handler_0x1a30.exit.i33
    i8 1, label %1173
  ]

1168:                                             ; preds = %1165
  %1169 = add nsw i32 %1166, -1
  %1170 = zext nneg i32 %1169 to i64
  %1171 = shl nuw nsw i64 %1148, %1170
  %1172 = trunc i64 %1171 to i32
  br label %1173

1173:                                             ; preds = %1168, %1165
  %1174 = phi i32 [ %1172, %1168 ], [ %1094, %1165 ]
  %1175 = shl i32 %1174, 1
  br label %Handler_0x1a30.exit.i33

1176:                                             ; preds = %__block_stub_0.16.exit
  %1177 = and i32 %1147, 15
  %1178 = trunc nuw nsw i32 %1177 to i8
  switch i8 %1178, label %1181 [
    i8 0, label %Handler_0x1a30.exit.i33
    i8 1, label %1179
  ]

1179:                                             ; preds = %1176
  %1180 = lshr i32 %1094, 1
  br label %Handler_0x1a30.exit.i33

1181:                                             ; preds = %1176
  %1182 = add nsw i32 %1177, -1
  %1183 = zext nneg i32 %1182 to i64
  %1184 = lshr i64 %1148, %1183
  %1185 = lshr i64 %1184, 1
  %1186 = trunc nuw nsw i64 %1185 to i32
  br label %Handler_0x1a30.exit.i33

1187:                                             ; preds = %__block_stub_0.16.exit
  unreachable

Handler_0x1a30.exit.i33:                          ; preds = %1181, %1179, %1176, %1173, %1165, %1162, %1160, %1158, %1156, %1154, %1152
  %1188 = phi i32 [ %1180, %1179 ], [ %1153, %1152 ], [ %1155, %1154 ], [ %1157, %1156 ], [ %1159, %1158 ], [ %1161, %1160 ], [ %1164, %1162 ], [ %1094, %1165 ], [ %1175, %1173 ], [ %1094, %1176 ], [ %1186, %1181 ]
  store i32 %1188, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %1189 = load i32, ptr %56, align 1
  %1190 = load i32, ptr %58, align 1
  %1191 = icmp ugt i32 %1189, %1190
  br i1 %1191, label %inst_0x1dba.i.i35, label %__block_stub_0.14.exit

inst_0x1dba.i.i35:                                ; preds = %Handler_0x1a30.exit.i33
  tail call void @exit(i32 1) #3
  unreachable

__block_stub_0.14.exit:                           ; preds = %Handler_0x1a30.exit.i33
  %1192 = load i64, ptr %61, align 1
  %1193 = load i32, ptr %63, align 1
  %1194 = trunc i32 %1193 to i16
  %1195 = getelementptr inbounds nuw i8, ptr %4, i64 %1192
  store i16 %1194, ptr %1195, align 1
  %1196 = load i16, ptr %1144, align 1
  %1197 = zext i16 %1196 to i32
  store i32 %1197, ptr %5, align 1
  store i32 3, ptr %6, align 1
  %1198 = zext i32 %1188 to i64
  switch i64 %1151, label %1234 [
    i64 0, label %1199
    i64 1, label %1201
    i64 2, label %1203
    i64 3, label %1205
    i64 4, label %1207
    i64 5, label %1209
    i64 6, label %1212
    i64 7, label %1223
  ]

1199:                                             ; preds = %__block_stub_0.14.exit
  %1200 = add i32 %1188, %1147
  br label %Handler_0x1d90.exit.i37

1201:                                             ; preds = %__block_stub_0.14.exit
  %1202 = sub i32 %1188, %1147
  br label %Handler_0x1d90.exit.i37

1203:                                             ; preds = %__block_stub_0.14.exit
  %1204 = and i32 %1188, %1147
  br label %Handler_0x1d90.exit.i37

1205:                                             ; preds = %__block_stub_0.14.exit
  %1206 = or i32 %1188, %1147
  br label %Handler_0x1d90.exit.i37

1207:                                             ; preds = %__block_stub_0.14.exit
  %1208 = xor i32 %1188, %1147
  br label %Handler_0x1d90.exit.i37

1209:                                             ; preds = %__block_stub_0.14.exit
  %1210 = and i32 %1188, 65535
  %1211 = xor i32 %1210, 65535
  br label %Handler_0x1d90.exit.i37

1212:                                             ; preds = %__block_stub_0.14.exit
  %1213 = and i32 %1147, 15
  %1214 = trunc nuw nsw i32 %1213 to i8
  switch i8 %1214, label %1215 [
    i8 0, label %Handler_0x1d90.exit.i37
    i8 1, label %1220
  ]

1215:                                             ; preds = %1212
  %1216 = add nsw i32 %1213, -1
  %1217 = zext nneg i32 %1216 to i64
  %1218 = shl nuw nsw i64 %1198, %1217
  %1219 = trunc i64 %1218 to i32
  br label %1220

1220:                                             ; preds = %1215, %1212
  %1221 = phi i32 [ %1219, %1215 ], [ %1188, %1212 ]
  %1222 = shl i32 %1221, 1
  br label %Handler_0x1d90.exit.i37

1223:                                             ; preds = %__block_stub_0.14.exit
  %1224 = and i32 %1147, 15
  %1225 = trunc nuw nsw i32 %1224 to i8
  switch i8 %1225, label %1228 [
    i8 0, label %Handler_0x1d90.exit.i37
    i8 1, label %1226
  ]

1226:                                             ; preds = %1223
  %1227 = lshr i32 %1188, 1
  br label %Handler_0x1d90.exit.i37

1228:                                             ; preds = %1223
  %1229 = add nsw i32 %1224, -1
  %1230 = zext nneg i32 %1229 to i64
  %1231 = lshr i64 %1198, %1230
  %1232 = lshr i64 %1231, 1
  %1233 = trunc nuw nsw i64 %1232 to i32
  br label %Handler_0x1d90.exit.i37

1234:                                             ; preds = %__block_stub_0.14.exit
  unreachable

Handler_0x1d90.exit.i37:                          ; preds = %1228, %1226, %1223, %1220, %1212, %1209, %1207, %1205, %1203, %1201, %1199
  %1235 = phi i32 [ %1227, %1226 ], [ %1200, %1199 ], [ %1202, %1201 ], [ %1204, %1203 ], [ %1206, %1205 ], [ %1208, %1207 ], [ %1211, %1209 ], [ %1188, %1212 ], [ %1222, %1220 ], [ %1188, %1223 ], [ %1233, %1228 ]
  %1236 = load i64, ptr %61, align 1
  %1237 = load i32, ptr %63, align 1
  %1238 = trunc i32 %1237 to i16
  %1239 = getelementptr inbounds nuw i8, ptr %4, i64 %1236
  store i16 %1238, ptr %1239, align 1
  store i32 %722, ptr %122, align 1
  %1240 = zext i32 %1139 to i64
  switch i64 %583, label %1276 [
    i64 0, label %1241
    i64 1, label %1243
    i64 2, label %1245
    i64 3, label %1247
    i64 4, label %1249
    i64 5, label %1251
    i64 6, label %1254
    i64 7, label %1265
  ]

1241:                                             ; preds = %Handler_0x1d90.exit.i37
  %1242 = add i32 %1139, %1007
  br label %__block_stub_0.23.exit

1243:                                             ; preds = %Handler_0x1d90.exit.i37
  %1244 = sub i32 %1139, %1007
  br label %__block_stub_0.23.exit

1245:                                             ; preds = %Handler_0x1d90.exit.i37
  %1246 = and i32 %1139, %1007
  br label %__block_stub_0.23.exit

1247:                                             ; preds = %Handler_0x1d90.exit.i37
  %1248 = or i32 %1139, %1007
  br label %__block_stub_0.23.exit

1249:                                             ; preds = %Handler_0x1d90.exit.i37
  %1250 = xor i32 %1139, %1007
  br label %__block_stub_0.23.exit

1251:                                             ; preds = %Handler_0x1d90.exit.i37
  %1252 = and i32 %1139, 65535
  %1253 = xor i32 %1252, 65535
  br label %__block_stub_0.23.exit

1254:                                             ; preds = %Handler_0x1d90.exit.i37
  %1255 = and i32 %1007, 15
  %1256 = trunc nuw nsw i32 %1255 to i8
  switch i8 %1256, label %1257 [
    i8 0, label %__block_stub_0.23.exit
    i8 1, label %1262
  ]

1257:                                             ; preds = %1254
  %1258 = add nsw i32 %1255, -1
  %1259 = zext nneg i32 %1258 to i64
  %1260 = shl nuw nsw i64 %1240, %1259
  %1261 = trunc i64 %1260 to i32
  br label %1262

1262:                                             ; preds = %1257, %1254
  %1263 = phi i32 [ %1261, %1257 ], [ %1139, %1254 ]
  %1264 = shl i32 %1263, 1
  br label %__block_stub_0.23.exit

1265:                                             ; preds = %Handler_0x1d90.exit.i37
  %1266 = and i32 %1007, 15
  %1267 = trunc nuw nsw i32 %1266 to i8
  switch i8 %1267, label %1270 [
    i8 0, label %__block_stub_0.23.exit
    i8 1, label %1268
  ]

1268:                                             ; preds = %1265
  %1269 = lshr i32 %1139, 1
  br label %__block_stub_0.23.exit

1270:                                             ; preds = %1265
  %1271 = add nsw i32 %1266, -1
  %1272 = zext nneg i32 %1271 to i64
  %1273 = lshr i64 %1240, %1272
  %1274 = lshr i64 %1273, 1
  %1275 = trunc nuw nsw i64 %1274 to i32
  br label %__block_stub_0.23.exit

1276:                                             ; preds = %Handler_0x1d90.exit.i37
  unreachable

__block_stub_0.23.exit:                           ; preds = %1270, %1268, %1265, %1262, %1254, %1251, %1249, %1247, %1245, %1243, %1241
  %1277 = phi i32 [ %1269, %1268 ], [ %1242, %1241 ], [ %1244, %1243 ], [ %1246, %1245 ], [ %1248, %1247 ], [ %1250, %1249 ], [ %1253, %1251 ], [ %1139, %1254 ], [ %1264, %1262 ], [ %1139, %1265 ], [ %1275, %1270 ]
  store i32 %70, ptr %68, align 1
  store i16 %1000, ptr %401, align 1
  %1278 = load i16, ptr %1144, align 1
  %1279 = zext i16 %1278 to i32
  store i32 %1279, ptr %5, align 1
  %1280 = zext i32 %1235 to i64
  switch i64 %1151, label %1316 [
    i64 0, label %1281
    i64 1, label %1283
    i64 2, label %1285
    i64 3, label %1287
    i64 4, label %1289
    i64 5, label %1291
    i64 6, label %1294
    i64 7, label %1305
  ]

1281:                                             ; preds = %__block_stub_0.23.exit
  %1282 = add i32 %1235, %1147
  br label %Handler_0x1d90.exit.i41

1283:                                             ; preds = %__block_stub_0.23.exit
  %1284 = sub i32 %1235, %1147
  br label %Handler_0x1d90.exit.i41

1285:                                             ; preds = %__block_stub_0.23.exit
  %1286 = and i32 %1235, %1147
  br label %Handler_0x1d90.exit.i41

1287:                                             ; preds = %__block_stub_0.23.exit
  %1288 = or i32 %1235, %1147
  br label %Handler_0x1d90.exit.i41

1289:                                             ; preds = %__block_stub_0.23.exit
  %1290 = xor i32 %1235, %1147
  br label %Handler_0x1d90.exit.i41

1291:                                             ; preds = %__block_stub_0.23.exit
  %1292 = and i32 %1235, 65535
  %1293 = xor i32 %1292, 65535
  br label %Handler_0x1d90.exit.i41

1294:                                             ; preds = %__block_stub_0.23.exit
  %1295 = and i32 %1147, 15
  %1296 = trunc nuw nsw i32 %1295 to i8
  switch i8 %1296, label %1297 [
    i8 0, label %Handler_0x1d90.exit.i41
    i8 1, label %1302
  ]

1297:                                             ; preds = %1294
  %1298 = add nsw i32 %1295, -1
  %1299 = zext nneg i32 %1298 to i64
  %1300 = shl nuw nsw i64 %1280, %1299
  %1301 = trunc i64 %1300 to i32
  br label %1302

1302:                                             ; preds = %1297, %1294
  %1303 = phi i32 [ %1301, %1297 ], [ %1235, %1294 ]
  %1304 = shl i32 %1303, 1
  br label %Handler_0x1d90.exit.i41

1305:                                             ; preds = %__block_stub_0.23.exit
  %1306 = and i32 %1147, 15
  %1307 = trunc nuw nsw i32 %1306 to i8
  switch i8 %1307, label %1310 [
    i8 0, label %Handler_0x1d90.exit.i41
    i8 1, label %1308
  ]

1308:                                             ; preds = %1305
  %1309 = lshr i32 %1235, 1
  br label %Handler_0x1d90.exit.i41

1310:                                             ; preds = %1305
  %1311 = add nsw i32 %1306, -1
  %1312 = zext nneg i32 %1311 to i64
  %1313 = lshr i64 %1280, %1312
  %1314 = lshr i64 %1313, 1
  %1315 = trunc nuw nsw i64 %1314 to i32
  br label %Handler_0x1d90.exit.i41

1316:                                             ; preds = %__block_stub_0.23.exit
  unreachable

Handler_0x1d90.exit.i41:                          ; preds = %1310, %1308, %1305, %1302, %1294, %1291, %1289, %1287, %1285, %1283, %1281
  %1317 = phi i32 [ %1309, %1308 ], [ %1282, %1281 ], [ %1284, %1283 ], [ %1286, %1285 ], [ %1288, %1287 ], [ %1290, %1289 ], [ %1293, %1291 ], [ %1235, %1294 ], [ %1304, %1302 ], [ %1235, %1305 ], [ %1315, %1310 ]
  %1318 = load i64, ptr %61, align 1
  %1319 = load i32, ptr %63, align 1
  %1320 = trunc i32 %1319 to i16
  %1321 = getelementptr inbounds nuw i8, ptr %4, i64 %1318
  store i16 %1320, ptr %1321, align 1
  store i32 0, ptr %67, align 1
  store i32 0, ptr %123, align 1
  store i32 %722, ptr %404, align 1
  store i32 %1006, ptr %124, align 1
  %1322 = zext i32 %1277 to i64
  switch i64 %1102, label %1358 [
    i64 0, label %1323
    i64 1, label %1325
    i64 2, label %1327
    i64 3, label %1329
    i64 4, label %1331
    i64 5, label %1333
    i64 6, label %1336
    i64 7, label %1347
  ]

1323:                                             ; preds = %Handler_0x1d90.exit.i41
  %1324 = add i32 %1277, %1007
  br label %__block_stub_0.8.exit

1325:                                             ; preds = %Handler_0x1d90.exit.i41
  %1326 = sub i32 %1277, %1007
  br label %__block_stub_0.8.exit

1327:                                             ; preds = %Handler_0x1d90.exit.i41
  %1328 = and i32 %1277, %1007
  br label %__block_stub_0.8.exit

1329:                                             ; preds = %Handler_0x1d90.exit.i41
  %1330 = or i32 %1277, %1007
  br label %__block_stub_0.8.exit

1331:                                             ; preds = %Handler_0x1d90.exit.i41
  %1332 = xor i32 %1277, %1007
  br label %__block_stub_0.8.exit

1333:                                             ; preds = %Handler_0x1d90.exit.i41
  %1334 = and i32 %1277, 65535
  %1335 = xor i32 %1334, 65535
  br label %__block_stub_0.8.exit

1336:                                             ; preds = %Handler_0x1d90.exit.i41
  %1337 = and i32 %1007, 15
  %1338 = trunc nuw nsw i32 %1337 to i8
  switch i8 %1338, label %1339 [
    i8 0, label %__block_stub_0.8.exit
    i8 1, label %1344
  ]

1339:                                             ; preds = %1336
  %1340 = add nsw i32 %1337, -1
  %1341 = zext nneg i32 %1340 to i64
  %1342 = shl nuw nsw i64 %1322, %1341
  %1343 = trunc i64 %1342 to i32
  br label %1344

1344:                                             ; preds = %1339, %1336
  %1345 = phi i32 [ %1343, %1339 ], [ %1277, %1336 ]
  %1346 = shl i32 %1345, 1
  br label %__block_stub_0.8.exit

1347:                                             ; preds = %Handler_0x1d90.exit.i41
  %1348 = and i32 %1007, 15
  %1349 = trunc nuw nsw i32 %1348 to i8
  switch i8 %1349, label %1352 [
    i8 0, label %__block_stub_0.8.exit
    i8 1, label %1350
  ]

1350:                                             ; preds = %1347
  %1351 = lshr i32 %1277, 1
  br label %__block_stub_0.8.exit

1352:                                             ; preds = %1347
  %1353 = add nsw i32 %1348, -1
  %1354 = zext nneg i32 %1353 to i64
  %1355 = lshr i64 %1322, %1354
  %1356 = lshr i64 %1355, 1
  %1357 = trunc nuw nsw i64 %1356 to i32
  br label %__block_stub_0.8.exit

1358:                                             ; preds = %Handler_0x1d90.exit.i41
  unreachable

__block_stub_0.8.exit:                            ; preds = %1352, %1350, %1347, %1344, %1336, %1333, %1331, %1329, %1327, %1325, %1323
  %1359 = phi i32 [ %1351, %1350 ], [ %1324, %1323 ], [ %1326, %1325 ], [ %1328, %1327 ], [ %1330, %1329 ], [ %1332, %1331 ], [ %1335, %1333 ], [ %1277, %1336 ], [ %1346, %1344 ], [ %1277, %1347 ], [ %1357, %1352 ]
  store i32 %1359, ptr %129, align 1
  store i8 %1142, ptr %328, align 1
  store i8 %1051, ptr %333, align 1
  store i8 %1054, ptr %403, align 1
  store i16 %1000, ptr %337, align 1
  %1360 = load i16, ptr %1144, align 1
  %1361 = zext i16 %1360 to i32
  store i32 %1361, ptr %5, align 1
  %1362 = zext i32 %1317 to i64
  switch i64 %1151, label %1398 [
    i64 0, label %1363
    i64 1, label %1365
    i64 2, label %1367
    i64 3, label %1369
    i64 4, label %1371
    i64 5, label %1373
    i64 6, label %1376
    i64 7, label %1387
  ]

1363:                                             ; preds = %__block_stub_0.8.exit
  %1364 = add i32 %1317, %1147
  br label %__block_stub_0.7.exit

1365:                                             ; preds = %__block_stub_0.8.exit
  %1366 = sub i32 %1317, %1147
  br label %__block_stub_0.7.exit

1367:                                             ; preds = %__block_stub_0.8.exit
  %1368 = and i32 %1317, %1147
  br label %__block_stub_0.7.exit

1369:                                             ; preds = %__block_stub_0.8.exit
  %1370 = or i32 %1317, %1147
  br label %__block_stub_0.7.exit

1371:                                             ; preds = %__block_stub_0.8.exit
  %1372 = xor i32 %1317, %1147
  br label %__block_stub_0.7.exit

1373:                                             ; preds = %__block_stub_0.8.exit
  %1374 = and i32 %1317, 65535
  %1375 = xor i32 %1374, 65535
  br label %__block_stub_0.7.exit

1376:                                             ; preds = %__block_stub_0.8.exit
  %1377 = and i32 %1147, 15
  %1378 = trunc nuw nsw i32 %1377 to i8
  switch i8 %1378, label %1379 [
    i8 0, label %__block_stub_0.7.exit
    i8 1, label %1384
  ]

1379:                                             ; preds = %1376
  %1380 = add nsw i32 %1377, -1
  %1381 = zext nneg i32 %1380 to i64
  %1382 = shl nuw nsw i64 %1362, %1381
  %1383 = trunc i64 %1382 to i32
  br label %1384

1384:                                             ; preds = %1379, %1376
  %1385 = phi i32 [ %1383, %1379 ], [ %1317, %1376 ]
  %1386 = shl i32 %1385, 1
  br label %__block_stub_0.7.exit

1387:                                             ; preds = %__block_stub_0.8.exit
  %1388 = and i32 %1147, 15
  %1389 = trunc nuw nsw i32 %1388 to i8
  switch i8 %1389, label %1392 [
    i8 0, label %__block_stub_0.7.exit
    i8 1, label %1390
  ]

1390:                                             ; preds = %1387
  %1391 = lshr i32 %1317, 1
  br label %__block_stub_0.7.exit

1392:                                             ; preds = %1387
  %1393 = add nsw i32 %1388, -1
  %1394 = zext nneg i32 %1393 to i64
  %1395 = lshr i64 %1362, %1394
  %1396 = lshr i64 %1395, 1
  %1397 = trunc nuw nsw i64 %1396 to i32
  br label %__block_stub_0.7.exit

1398:                                             ; preds = %__block_stub_0.8.exit
  unreachable

__block_stub_0.7.exit:                            ; preds = %1392, %1390, %1387, %1384, %1376, %1373, %1371, %1369, %1367, %1365, %1363
  %1399 = phi i32 [ %1391, %1390 ], [ %1364, %1363 ], [ %1366, %1365 ], [ %1368, %1367 ], [ %1370, %1369 ], [ %1372, %1371 ], [ %1375, %1373 ], [ %1317, %1376 ], [ %1386, %1384 ], [ %1317, %1387 ], [ %1397, %1392 ]
  store i32 %1399, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %1400 = load i64, ptr %61, align 1
  %1401 = load i32, ptr %63, align 1
  %1402 = trunc i32 %1401 to i16
  %1403 = getelementptr inbounds nuw i8, ptr %4, i64 %1400
  store i16 %1402, ptr %1403, align 1
  store i16 12, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99656 to ptr), align 2
  store i16 3, ptr inttoptr (i64 99660 to ptr), align 2
  store i16 99, ptr inttoptr (i64 99664 to ptr), align 2
  %1404 = load i16, ptr %1144, align 1
  %1405 = zext i16 %1404 to i32
  store i32 %1405, ptr %5, align 1
  %1406 = zext i32 %1399 to i64
  switch i64 %1151, label %1442 [
    i64 0, label %1407
    i64 1, label %1409
    i64 2, label %1411
    i64 3, label %1413
    i64 4, label %1415
    i64 5, label %1417
    i64 6, label %1420
    i64 7, label %1431
  ]

1407:                                             ; preds = %__block_stub_0.7.exit
  %1408 = add i32 %1399, %1147
  br label %Handler_0x1d90.exit.i48

1409:                                             ; preds = %__block_stub_0.7.exit
  %1410 = sub i32 %1399, %1147
  br label %Handler_0x1d90.exit.i48

1411:                                             ; preds = %__block_stub_0.7.exit
  %1412 = and i32 %1399, %1147
  br label %Handler_0x1d90.exit.i48

1413:                                             ; preds = %__block_stub_0.7.exit
  %1414 = or i32 %1399, %1147
  br label %Handler_0x1d90.exit.i48

1415:                                             ; preds = %__block_stub_0.7.exit
  %1416 = xor i32 %1399, %1147
  br label %Handler_0x1d90.exit.i48

1417:                                             ; preds = %__block_stub_0.7.exit
  %1418 = and i32 %1399, 65535
  %1419 = xor i32 %1418, 65535
  br label %Handler_0x1d90.exit.i48

1420:                                             ; preds = %__block_stub_0.7.exit
  %1421 = and i32 %1147, 15
  %1422 = trunc nuw nsw i32 %1421 to i8
  switch i8 %1422, label %1423 [
    i8 0, label %Handler_0x1d90.exit.i48
    i8 1, label %1428
  ]

1423:                                             ; preds = %1420
  %1424 = add nsw i32 %1421, -1
  %1425 = zext nneg i32 %1424 to i64
  %1426 = shl nuw nsw i64 %1406, %1425
  %1427 = trunc i64 %1426 to i32
  br label %1428

1428:                                             ; preds = %1423, %1420
  %1429 = phi i32 [ %1427, %1423 ], [ %1399, %1420 ]
  %1430 = shl i32 %1429, 1
  br label %Handler_0x1d90.exit.i48

1431:                                             ; preds = %__block_stub_0.7.exit
  %1432 = and i32 %1147, 15
  %1433 = trunc nuw nsw i32 %1432 to i8
  switch i8 %1433, label %1436 [
    i8 0, label %Handler_0x1d90.exit.i48
    i8 1, label %1434
  ]

1434:                                             ; preds = %1431
  %1435 = lshr i32 %1399, 1
  br label %Handler_0x1d90.exit.i48

1436:                                             ; preds = %1431
  %1437 = add nsw i32 %1432, -1
  %1438 = zext nneg i32 %1437 to i64
  %1439 = lshr i64 %1406, %1438
  %1440 = lshr i64 %1439, 1
  %1441 = trunc nuw nsw i64 %1440 to i32
  br label %Handler_0x1d90.exit.i48

1442:                                             ; preds = %__block_stub_0.7.exit
  unreachable

Handler_0x1d90.exit.i48:                          ; preds = %1436, %1434, %1431, %1428, %1420, %1417, %1415, %1413, %1411, %1409, %1407
  %1443 = phi i32 [ %1435, %1434 ], [ %1408, %1407 ], [ %1410, %1409 ], [ %1412, %1411 ], [ %1414, %1413 ], [ %1416, %1415 ], [ %1419, %1417 ], [ %1399, %1420 ], [ %1430, %1428 ], [ %1399, %1431 ], [ %1441, %1436 ]
  %1444 = load i64, ptr %61, align 1
  %1445 = load i32, ptr %63, align 1
  %1446 = trunc i32 %1445 to i16
  %1447 = getelementptr inbounds nuw i8, ptr %4, i64 %1444
  store i16 %1446, ptr %1447, align 1
  %1448 = zext i32 %1359 to i64
  switch i64 %1010, label %1484 [
    i64 0, label %1449
    i64 1, label %1451
    i64 2, label %1453
    i64 3, label %1455
    i64 4, label %1457
    i64 5, label %1459
    i64 6, label %1462
    i64 7, label %1473
  ]

1449:                                             ; preds = %Handler_0x1d90.exit.i48
  %1450 = add i32 %1359, %1007
  br label %__block_stub_0.6.exit

1451:                                             ; preds = %Handler_0x1d90.exit.i48
  %1452 = sub i32 %1359, %1007
  br label %__block_stub_0.6.exit

1453:                                             ; preds = %Handler_0x1d90.exit.i48
  %1454 = and i32 %1359, %1007
  br label %__block_stub_0.6.exit

1455:                                             ; preds = %Handler_0x1d90.exit.i48
  %1456 = or i32 %1359, %1007
  br label %__block_stub_0.6.exit

1457:                                             ; preds = %Handler_0x1d90.exit.i48
  %1458 = xor i32 %1359, %1007
  br label %__block_stub_0.6.exit

1459:                                             ; preds = %Handler_0x1d90.exit.i48
  %1460 = and i32 %1359, 65535
  %1461 = xor i32 %1460, 65535
  br label %__block_stub_0.6.exit

1462:                                             ; preds = %Handler_0x1d90.exit.i48
  %1463 = and i32 %1007, 15
  %1464 = trunc nuw nsw i32 %1463 to i8
  switch i8 %1464, label %1465 [
    i8 0, label %__block_stub_0.6.exit
    i8 1, label %1470
  ]

1465:                                             ; preds = %1462
  %1466 = add nsw i32 %1463, -1
  %1467 = zext nneg i32 %1466 to i64
  %1468 = shl nuw nsw i64 %1448, %1467
  %1469 = trunc i64 %1468 to i32
  br label %1470

1470:                                             ; preds = %1465, %1462
  %1471 = phi i32 [ %1469, %1465 ], [ %1359, %1462 ]
  %1472 = shl i32 %1471, 1
  br label %__block_stub_0.6.exit

1473:                                             ; preds = %Handler_0x1d90.exit.i48
  %1474 = and i32 %1007, 15
  %1475 = trunc nuw nsw i32 %1474 to i8
  switch i8 %1475, label %1478 [
    i8 0, label %__block_stub_0.6.exit
    i8 1, label %1476
  ]

1476:                                             ; preds = %1473
  %1477 = lshr i32 %1359, 1
  br label %__block_stub_0.6.exit

1478:                                             ; preds = %1473
  %1479 = add nsw i32 %1474, -1
  %1480 = zext nneg i32 %1479 to i64
  %1481 = lshr i64 %1448, %1480
  %1482 = lshr i64 %1481, 1
  %1483 = trunc nuw nsw i64 %1482 to i32
  br label %__block_stub_0.6.exit

1484:                                             ; preds = %Handler_0x1d90.exit.i48
  unreachable

__block_stub_0.6.exit:                            ; preds = %1478, %1476, %1473, %1470, %1462, %1459, %1457, %1455, %1453, %1451, %1449
  %1485 = phi i32 [ %1477, %1476 ], [ %1450, %1449 ], [ %1452, %1451 ], [ %1454, %1453 ], [ %1456, %1455 ], [ %1458, %1457 ], [ %1461, %1459 ], [ %1359, %1462 ], [ %1472, %1470 ], [ %1359, %1473 ], [ %1483, %1478 ]
  store i16 %1000, ptr %401, align 1
  %1486 = load i16, ptr %1144, align 1
  %1487 = zext i16 %1486 to i32
  store i32 %1487, ptr %5, align 1
  %1488 = zext i32 %1443 to i64
  switch i64 %1151, label %1524 [
    i64 0, label %1489
    i64 1, label %1491
    i64 2, label %1493
    i64 3, label %1495
    i64 4, label %1497
    i64 5, label %1499
    i64 6, label %1502
    i64 7, label %1513
  ]

1489:                                             ; preds = %__block_stub_0.6.exit
  %1490 = add i32 %1443, %1147
  br label %Handler_0x1d90.exit.i52

1491:                                             ; preds = %__block_stub_0.6.exit
  %1492 = sub i32 %1443, %1147
  br label %Handler_0x1d90.exit.i52

1493:                                             ; preds = %__block_stub_0.6.exit
  %1494 = and i32 %1443, %1147
  br label %Handler_0x1d90.exit.i52

1495:                                             ; preds = %__block_stub_0.6.exit
  %1496 = or i32 %1443, %1147
  br label %Handler_0x1d90.exit.i52

1497:                                             ; preds = %__block_stub_0.6.exit
  %1498 = xor i32 %1443, %1147
  br label %Handler_0x1d90.exit.i52

1499:                                             ; preds = %__block_stub_0.6.exit
  %1500 = and i32 %1443, 65535
  %1501 = xor i32 %1500, 65535
  br label %Handler_0x1d90.exit.i52

1502:                                             ; preds = %__block_stub_0.6.exit
  %1503 = and i32 %1147, 15
  %1504 = trunc nuw nsw i32 %1503 to i8
  switch i8 %1504, label %1505 [
    i8 0, label %Handler_0x1d90.exit.i52
    i8 1, label %1510
  ]

1505:                                             ; preds = %1502
  %1506 = add nsw i32 %1503, -1
  %1507 = zext nneg i32 %1506 to i64
  %1508 = shl nuw nsw i64 %1488, %1507
  %1509 = trunc i64 %1508 to i32
  br label %1510

1510:                                             ; preds = %1505, %1502
  %1511 = phi i32 [ %1509, %1505 ], [ %1443, %1502 ]
  %1512 = shl i32 %1511, 1
  br label %Handler_0x1d90.exit.i52

1513:                                             ; preds = %__block_stub_0.6.exit
  %1514 = and i32 %1147, 15
  %1515 = trunc nuw nsw i32 %1514 to i8
  switch i8 %1515, label %1518 [
    i8 0, label %Handler_0x1d90.exit.i52
    i8 1, label %1516
  ]

1516:                                             ; preds = %1513
  %1517 = lshr i32 %1443, 1
  br label %Handler_0x1d90.exit.i52

1518:                                             ; preds = %1513
  %1519 = add nsw i32 %1514, -1
  %1520 = zext nneg i32 %1519 to i64
  %1521 = lshr i64 %1488, %1520
  %1522 = lshr i64 %1521, 1
  %1523 = trunc nuw nsw i64 %1522 to i32
  br label %Handler_0x1d90.exit.i52

1524:                                             ; preds = %__block_stub_0.6.exit
  unreachable

Handler_0x1d90.exit.i52:                          ; preds = %1518, %1516, %1513, %1510, %1502, %1499, %1497, %1495, %1493, %1491, %1489
  %1525 = phi i32 [ %1517, %1516 ], [ %1490, %1489 ], [ %1492, %1491 ], [ %1494, %1493 ], [ %1496, %1495 ], [ %1498, %1497 ], [ %1501, %1499 ], [ %1443, %1502 ], [ %1512, %1510 ], [ %1443, %1513 ], [ %1523, %1518 ]
  %1526 = load i64, ptr %61, align 1
  %1527 = load i32, ptr %63, align 1
  %1528 = trunc i32 %1527 to i16
  %1529 = getelementptr inbounds nuw i8, ptr %4, i64 %1526
  store i16 %1528, ptr %1529, align 1
  store i32 0, ptr %67, align 1
  store i32 %999, ptr %122, align 1
  store i32 0, ptr %123, align 1
  store i32 %722, ptr %404, align 1
  store i32 %1006, ptr %124, align 1
  %1530 = zext i32 %1485 to i64
  switch i64 %1102, label %1566 [
    i64 0, label %1531
    i64 1, label %1533
    i64 2, label %1535
    i64 3, label %1537
    i64 4, label %1539
    i64 5, label %1541
    i64 6, label %1544
    i64 7, label %1555
  ]

1531:                                             ; preds = %Handler_0x1d90.exit.i52
  %1532 = add i32 %1485, %1007
  br label %__block_stub_0.5.exit

1533:                                             ; preds = %Handler_0x1d90.exit.i52
  %1534 = sub i32 %1485, %1007
  br label %__block_stub_0.5.exit

1535:                                             ; preds = %Handler_0x1d90.exit.i52
  %1536 = and i32 %1485, %1007
  br label %__block_stub_0.5.exit

1537:                                             ; preds = %Handler_0x1d90.exit.i52
  %1538 = or i32 %1485, %1007
  br label %__block_stub_0.5.exit

1539:                                             ; preds = %Handler_0x1d90.exit.i52
  %1540 = xor i32 %1485, %1007
  br label %__block_stub_0.5.exit

1541:                                             ; preds = %Handler_0x1d90.exit.i52
  %1542 = and i32 %1485, 65535
  %1543 = xor i32 %1542, 65535
  br label %__block_stub_0.5.exit

1544:                                             ; preds = %Handler_0x1d90.exit.i52
  %1545 = and i32 %1007, 15
  %1546 = trunc nuw nsw i32 %1545 to i8
  switch i8 %1546, label %1547 [
    i8 0, label %__block_stub_0.5.exit
    i8 1, label %1552
  ]

1547:                                             ; preds = %1544
  %1548 = add nsw i32 %1545, -1
  %1549 = zext nneg i32 %1548 to i64
  %1550 = shl nuw nsw i64 %1530, %1549
  %1551 = trunc i64 %1550 to i32
  br label %1552

1552:                                             ; preds = %1547, %1544
  %1553 = phi i32 [ %1551, %1547 ], [ %1485, %1544 ]
  %1554 = shl i32 %1553, 1
  br label %__block_stub_0.5.exit

1555:                                             ; preds = %Handler_0x1d90.exit.i52
  %1556 = and i32 %1007, 15
  %1557 = trunc nuw nsw i32 %1556 to i8
  switch i8 %1557, label %1560 [
    i8 0, label %__block_stub_0.5.exit
    i8 1, label %1558
  ]

1558:                                             ; preds = %1555
  %1559 = lshr i32 %1485, 1
  br label %__block_stub_0.5.exit

1560:                                             ; preds = %1555
  %1561 = add nsw i32 %1556, -1
  %1562 = zext nneg i32 %1561 to i64
  %1563 = lshr i64 %1530, %1562
  %1564 = lshr i64 %1563, 1
  %1565 = trunc nuw nsw i64 %1564 to i32
  br label %__block_stub_0.5.exit

1566:                                             ; preds = %Handler_0x1d90.exit.i52
  unreachable

__block_stub_0.5.exit:                            ; preds = %1560, %1558, %1555, %1552, %1544, %1541, %1539, %1537, %1535, %1533, %1531
  %1567 = phi i32 [ %1559, %1558 ], [ %1532, %1531 ], [ %1534, %1533 ], [ %1536, %1535 ], [ %1538, %1537 ], [ %1540, %1539 ], [ %1543, %1541 ], [ %1485, %1544 ], [ %1554, %1552 ], [ %1485, %1555 ], [ %1565, %1560 ]
  store i32 %1567, ptr %129, align 1
  store i8 %1142, ptr %328, align 1
  store i8 %1051, ptr %333, align 1
  store i8 %1054, ptr %403, align 1
  store i32 %70, ptr %68, align 1
  store i16 %1000, ptr %337, align 1
  %1568 = load i16, ptr %1144, align 1
  %1569 = zext i16 %1568 to i32
  store i32 %1569, ptr %5, align 1
  store i32 2, ptr %6, align 1
  %1570 = zext i32 %1525 to i64
  switch i64 %1151, label %1606 [
    i64 0, label %1571
    i64 1, label %1573
    i64 2, label %1575
    i64 3, label %1577
    i64 4, label %1579
    i64 5, label %1581
    i64 6, label %1584
    i64 7, label %1595
  ]

1571:                                             ; preds = %__block_stub_0.5.exit
  %1572 = add i32 %1525, %1147
  br label %Handler_0x1d90.exit.i56

1573:                                             ; preds = %__block_stub_0.5.exit
  %1574 = sub i32 %1525, %1147
  br label %Handler_0x1d90.exit.i56

1575:                                             ; preds = %__block_stub_0.5.exit
  %1576 = and i32 %1525, %1147
  br label %Handler_0x1d90.exit.i56

1577:                                             ; preds = %__block_stub_0.5.exit
  %1578 = or i32 %1525, %1147
  br label %Handler_0x1d90.exit.i56

1579:                                             ; preds = %__block_stub_0.5.exit
  %1580 = xor i32 %1525, %1147
  br label %Handler_0x1d90.exit.i56

1581:                                             ; preds = %__block_stub_0.5.exit
  %1582 = and i32 %1525, 65535
  %1583 = xor i32 %1582, 65535
  br label %Handler_0x1d90.exit.i56

1584:                                             ; preds = %__block_stub_0.5.exit
  %1585 = and i32 %1147, 15
  %1586 = trunc nuw nsw i32 %1585 to i8
  switch i8 %1586, label %1587 [
    i8 0, label %Handler_0x1d90.exit.i56
    i8 1, label %1592
  ]

1587:                                             ; preds = %1584
  %1588 = add nsw i32 %1585, -1
  %1589 = zext nneg i32 %1588 to i64
  %1590 = shl nuw nsw i64 %1570, %1589
  %1591 = trunc i64 %1590 to i32
  br label %1592

1592:                                             ; preds = %1587, %1584
  %1593 = phi i32 [ %1591, %1587 ], [ %1525, %1584 ]
  %1594 = shl i32 %1593, 1
  br label %Handler_0x1d90.exit.i56

1595:                                             ; preds = %__block_stub_0.5.exit
  %1596 = and i32 %1147, 15
  %1597 = trunc nuw nsw i32 %1596 to i8
  switch i8 %1597, label %1600 [
    i8 0, label %Handler_0x1d90.exit.i56
    i8 1, label %1598
  ]

1598:                                             ; preds = %1595
  %1599 = lshr i32 %1525, 1
  br label %Handler_0x1d90.exit.i56

1600:                                             ; preds = %1595
  %1601 = add nsw i32 %1596, -1
  %1602 = zext nneg i32 %1601 to i64
  %1603 = lshr i64 %1570, %1602
  %1604 = lshr i64 %1603, 1
  %1605 = trunc nuw nsw i64 %1604 to i32
  br label %Handler_0x1d90.exit.i56

1606:                                             ; preds = %__block_stub_0.5.exit
  unreachable

Handler_0x1d90.exit.i56:                          ; preds = %1600, %1598, %1595, %1592, %1584, %1581, %1579, %1577, %1575, %1573, %1571
  %1607 = phi i32 [ %1599, %1598 ], [ %1572, %1571 ], [ %1574, %1573 ], [ %1576, %1575 ], [ %1578, %1577 ], [ %1580, %1579 ], [ %1583, %1581 ], [ %1525, %1584 ], [ %1594, %1592 ], [ %1525, %1595 ], [ %1605, %1600 ]
  store i32 %1607, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %1608 = load i64, ptr %61, align 1
  %1609 = load i32, ptr %63, align 1
  %1610 = trunc i32 %1609 to i16
  %1611 = getelementptr inbounds nuw i8, ptr %4, i64 %1608
  store i16 %1610, ptr %1611, align 1
  %1612 = load i64, ptr %384, align 1
  %1613 = getelementptr inbounds nuw i8, ptr %4, i64 %1612
  %1614 = load i16, ptr %1613, align 1
  %1615 = zext i16 %1614 to i32
  store i32 %1615, ptr %385, align 1
  %1616 = load i32, ptr %389, align 1
  %1617 = zext i32 %1616 to i64
  %1618 = add nuw nsw i64 %1617, 2
  %1619 = load i32, ptr %390, align 1
  %1620 = zext i32 %1619 to i64
  %1621 = icmp samesign ugt i64 %1618, %1620
  br i1 %1621, label %inst_0x1dba.i1.i, label %Handler_0x1d90.exit2.i

inst_0x1dba.i1.i:                                 ; preds = %Handler_0x1d90.exit.i56
  tail call void @exit(i32 1) #3
  unreachable

Handler_0x1d90.exit2.i:                           ; preds = %Handler_0x1d90.exit.i56
  %1622 = load i32, ptr %406, align 1
  %1623 = zext i32 %1622 to i64
  %1624 = load i64, ptr %407, align 1
  %1625 = getelementptr i8, ptr %4, i64 %1624
  %1626 = getelementptr i8, ptr %1625, i64 %1623
  %1627 = load i8, ptr %1626, align 1
  %1628 = zext i8 %1627 to i32
  store i32 %1628, ptr %177, align 1
  switch i64 %1151, label %1664 [
    i64 0, label %1629
    i64 1, label %1631
    i64 2, label %1633
    i64 3, label %1635
    i64 4, label %1637
    i64 5, label %1639
    i64 6, label %1642
    i64 7, label %1653
  ]

1629:                                             ; preds = %Handler_0x1d90.exit2.i
  %1630 = add i32 %843, %761
  br label %Handler_0x1a30.exit3.i

1631:                                             ; preds = %Handler_0x1d90.exit2.i
  %1632 = sub i32 %761, %843
  br label %Handler_0x1a30.exit3.i

1633:                                             ; preds = %Handler_0x1d90.exit2.i
  %1634 = and i32 %843, %761
  br label %Handler_0x1a30.exit3.i

1635:                                             ; preds = %Handler_0x1d90.exit2.i
  %1636 = or i32 %843, %761
  br label %Handler_0x1a30.exit3.i

1637:                                             ; preds = %Handler_0x1d90.exit2.i
  %1638 = xor i32 %843, %761
  br label %Handler_0x1a30.exit3.i

1639:                                             ; preds = %Handler_0x1d90.exit2.i
  %1640 = and i32 %761, 65535
  %1641 = xor i32 %1640, 65535
  br label %Handler_0x1a30.exit3.i

1642:                                             ; preds = %Handler_0x1d90.exit2.i
  %1643 = and i32 %843, 15
  %1644 = trunc nuw nsw i32 %1643 to i8
  switch i8 %1644, label %1645 [
    i8 0, label %Handler_0x1a30.exit3.i
    i8 1, label %1650
  ]

1645:                                             ; preds = %1642
  %1646 = add nsw i32 %1643, -1
  %1647 = zext nneg i32 %1646 to i64
  %1648 = shl nuw nsw i64 %769, %1647
  %1649 = trunc i64 %1648 to i32
  br label %1650

1650:                                             ; preds = %1645, %1642
  %1651 = phi i32 [ %1649, %1645 ], [ %761, %1642 ]
  %1652 = shl i32 %1651, 1
  br label %Handler_0x1a30.exit3.i

1653:                                             ; preds = %Handler_0x1d90.exit2.i
  %1654 = and i32 %843, 15
  %1655 = trunc nuw nsw i32 %1654 to i8
  switch i8 %1655, label %1658 [
    i8 0, label %Handler_0x1a30.exit3.i
    i8 1, label %1656
  ]

1656:                                             ; preds = %1653
  %1657 = lshr i32 %761, 1
  br label %Handler_0x1a30.exit3.i

1658:                                             ; preds = %1653
  %1659 = add nsw i32 %1654, -1
  %1660 = zext nneg i32 %1659 to i64
  %1661 = lshr i64 %769, %1660
  %1662 = lshr i64 %1661, 1
  %1663 = trunc nuw nsw i64 %1662 to i32
  br label %Handler_0x1a30.exit3.i

1664:                                             ; preds = %Handler_0x1d90.exit2.i
  unreachable

Handler_0x1a30.exit3.i:                           ; preds = %1658, %1656, %1653, %1650, %1642, %1639, %1637, %1635, %1633, %1631, %1629
  %1665 = phi i32 [ %1657, %1656 ], [ %1630, %1629 ], [ %1632, %1631 ], [ %1634, %1633 ], [ %1636, %1635 ], [ %1638, %1637 ], [ %1641, %1639 ], [ %761, %1642 ], [ %1652, %1650 ], [ %761, %1653 ], [ %1663, %1658 ]
  %1666 = load i32, ptr %229, align 1
  %1667 = zext i32 %1666 to i64
  %1668 = getelementptr i8, ptr %1625, i64 %1667
  %1669 = load i8, ptr %1668, align 1
  %1670 = zext i8 %1669 to i32
  store i32 %1670, ptr %229, align 1
  %1671 = zext i32 %1665 to i64
  switch i64 %1010, label %1707 [
    i64 0, label %1672
    i64 1, label %1674
    i64 2, label %1676
    i64 3, label %1678
    i64 4, label %1680
    i64 5, label %1682
    i64 6, label %1685
    i64 7, label %1696
  ]

1672:                                             ; preds = %Handler_0x1a30.exit3.i
  %1673 = add i32 %1665, %843
  br label %Handler_0x1a30.exit4.i57

1674:                                             ; preds = %Handler_0x1a30.exit3.i
  %1675 = sub i32 %1665, %843
  br label %Handler_0x1a30.exit4.i57

1676:                                             ; preds = %Handler_0x1a30.exit3.i
  %1677 = and i32 %1665, %843
  br label %Handler_0x1a30.exit4.i57

1678:                                             ; preds = %Handler_0x1a30.exit3.i
  %1679 = or i32 %1665, %843
  br label %Handler_0x1a30.exit4.i57

1680:                                             ; preds = %Handler_0x1a30.exit3.i
  %1681 = xor i32 %1665, %843
  br label %Handler_0x1a30.exit4.i57

1682:                                             ; preds = %Handler_0x1a30.exit3.i
  %1683 = and i32 %1665, 65535
  %1684 = xor i32 %1683, 65535
  br label %Handler_0x1a30.exit4.i57

1685:                                             ; preds = %Handler_0x1a30.exit3.i
  %1686 = and i32 %843, 15
  %1687 = trunc nuw nsw i32 %1686 to i8
  switch i8 %1687, label %1688 [
    i8 0, label %Handler_0x1a30.exit4.i57
    i8 1, label %1693
  ]

1688:                                             ; preds = %1685
  %1689 = add nsw i32 %1686, -1
  %1690 = zext nneg i32 %1689 to i64
  %1691 = shl nuw nsw i64 %1671, %1690
  %1692 = trunc i64 %1691 to i32
  br label %1693

1693:                                             ; preds = %1688, %1685
  %1694 = phi i32 [ %1692, %1688 ], [ %1665, %1685 ]
  %1695 = shl i32 %1694, 1
  br label %Handler_0x1a30.exit4.i57

1696:                                             ; preds = %Handler_0x1a30.exit3.i
  %1697 = and i32 %843, 15
  %1698 = trunc nuw nsw i32 %1697 to i8
  switch i8 %1698, label %1701 [
    i8 0, label %Handler_0x1a30.exit4.i57
    i8 1, label %1699
  ]

1699:                                             ; preds = %1696
  %1700 = lshr i32 %1665, 1
  br label %Handler_0x1a30.exit4.i57

1701:                                             ; preds = %1696
  %1702 = add nsw i32 %1697, -1
  %1703 = zext nneg i32 %1702 to i64
  %1704 = lshr i64 %1671, %1703
  %1705 = lshr i64 %1704, 1
  %1706 = trunc nuw nsw i64 %1705 to i32
  br label %Handler_0x1a30.exit4.i57

1707:                                             ; preds = %Handler_0x1a30.exit3.i
  unreachable

Handler_0x1a30.exit4.i57:                         ; preds = %1701, %1699, %1696, %1693, %1685, %1682, %1680, %1678, %1676, %1674, %1672
  %1708 = phi i32 [ %1700, %1699 ], [ %1673, %1672 ], [ %1675, %1674 ], [ %1677, %1676 ], [ %1679, %1678 ], [ %1681, %1680 ], [ %1684, %1682 ], [ %1665, %1685 ], [ %1695, %1693 ], [ %1665, %1696 ], [ %1706, %1701 ]
  store i32 %1708, ptr %228, align 1
  %1709 = zext i32 %1567 to i64
  %1710 = load i64, ptr %280, align 1
  %1711 = add i64 %1710, -6368
  %1712 = tail call i64 @llvm.fshl.i64(i64 %1711, i64 %1711, i64 60)
  switch i64 %1712, label %1748 [
    i64 0, label %1713
    i64 1, label %1715
    i64 2, label %1717
    i64 3, label %1719
    i64 4, label %1721
    i64 5, label %1723
    i64 6, label %1726
    i64 7, label %1737
  ]

1713:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1714 = add i32 %1708, %1567
  br label %Handler_0x1a30.exit5.i58

1715:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1716 = sub i32 %1567, %1708
  br label %Handler_0x1a30.exit5.i58

1717:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1718 = and i32 %1708, %1567
  br label %Handler_0x1a30.exit5.i58

1719:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1720 = or i32 %1708, %1567
  br label %Handler_0x1a30.exit5.i58

1721:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1722 = xor i32 %1708, %1567
  br label %Handler_0x1a30.exit5.i58

1723:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1724 = and i32 %1567, 65535
  %1725 = xor i32 %1724, 65535
  br label %Handler_0x1a30.exit5.i58

1726:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1727 = and i32 %1708, 15
  %1728 = trunc nuw nsw i32 %1727 to i8
  switch i8 %1728, label %1729 [
    i8 0, label %Handler_0x1a30.exit5.i58
    i8 1, label %1734
  ]

1729:                                             ; preds = %1726
  %1730 = add nsw i32 %1727, -1
  %1731 = zext nneg i32 %1730 to i64
  %1732 = shl nuw nsw i64 %1709, %1731
  %1733 = trunc i64 %1732 to i32
  br label %1734

1734:                                             ; preds = %1729, %1726
  %1735 = phi i32 [ %1733, %1729 ], [ %1567, %1726 ]
  %1736 = shl i32 %1735, 1
  br label %Handler_0x1a30.exit5.i58

1737:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1738 = and i32 %1708, 15
  %1739 = trunc nuw nsw i32 %1738 to i8
  switch i8 %1739, label %1742 [
    i8 0, label %Handler_0x1a30.exit5.i58
    i8 1, label %1740
  ]

1740:                                             ; preds = %1737
  %1741 = lshr i32 %1567, 1
  br label %Handler_0x1a30.exit5.i58

1742:                                             ; preds = %1737
  %1743 = add nsw i32 %1738, -1
  %1744 = zext nneg i32 %1743 to i64
  %1745 = lshr i64 %1709, %1744
  %1746 = lshr i64 %1745, 1
  %1747 = trunc nuw nsw i64 %1746 to i32
  br label %Handler_0x1a30.exit5.i58

1748:                                             ; preds = %Handler_0x1a30.exit4.i57
  unreachable

Handler_0x1a30.exit5.i58:                         ; preds = %1742, %1740, %1737, %1734, %1726, %1723, %1721, %1719, %1717, %1715, %1713
  %1749 = phi i32 [ %1741, %1740 ], [ %1714, %1713 ], [ %1716, %1715 ], [ %1718, %1717 ], [ %1720, %1719 ], [ %1722, %1721 ], [ %1725, %1723 ], [ %1567, %1726 ], [ %1736, %1734 ], [ %1567, %1737 ], [ %1747, %1742 ]
  store i32 %1749, ptr %129, align 1
  store i32 2, ptr %187, align 1
  switch i64 %1151, label %1785 [
    i64 0, label %1750
    i64 1, label %1752
    i64 2, label %1754
    i64 3, label %1756
    i64 4, label %1758
    i64 5, label %1760
    i64 6, label %1763
    i64 7, label %1774
  ]

1750:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1751 = add i32 %843, %761
  br label %__block_stub_0.21.exit

1752:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1753 = sub i32 %761, %843
  br label %__block_stub_0.21.exit

1754:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1755 = and i32 %843, %761
  br label %__block_stub_0.21.exit

1756:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1757 = or i32 %843, %761
  br label %__block_stub_0.21.exit

1758:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1759 = xor i32 %843, %761
  br label %__block_stub_0.21.exit

1760:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1761 = and i32 %761, 65535
  %1762 = xor i32 %1761, 65535
  br label %__block_stub_0.21.exit

1763:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1764 = and i32 %843, 15
  %1765 = trunc nuw nsw i32 %1764 to i8
  switch i8 %1765, label %1766 [
    i8 0, label %__block_stub_0.21.exit
    i8 1, label %1771
  ]

1766:                                             ; preds = %1763
  %1767 = add nsw i32 %1764, -1
  %1768 = zext nneg i32 %1767 to i64
  %1769 = shl nuw nsw i64 %769, %1768
  %1770 = trunc i64 %1769 to i32
  br label %1771

1771:                                             ; preds = %1766, %1763
  %1772 = phi i32 [ %1770, %1766 ], [ %761, %1763 ]
  %1773 = shl i32 %1772, 1
  br label %__block_stub_0.21.exit

1774:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1775 = and i32 %843, 15
  %1776 = trunc nuw nsw i32 %1775 to i8
  switch i8 %1776, label %1779 [
    i8 0, label %__block_stub_0.21.exit
    i8 1, label %1777
  ]

1777:                                             ; preds = %1774
  %1778 = lshr i32 %761, 1
  br label %__block_stub_0.21.exit

1779:                                             ; preds = %1774
  %1780 = add nsw i32 %1775, -1
  %1781 = zext nneg i32 %1780 to i64
  %1782 = lshr i64 %769, %1781
  %1783 = lshr i64 %1782, 1
  %1784 = trunc nuw nsw i64 %1783 to i32
  br label %__block_stub_0.21.exit

1785:                                             ; preds = %Handler_0x1a30.exit5.i58
  unreachable

__block_stub_0.21.exit:                           ; preds = %1779, %1777, %1774, %1771, %1763, %1760, %1758, %1756, %1754, %1752, %1750
  %1786 = phi i32 [ %1778, %1777 ], [ %1751, %1750 ], [ %1753, %1752 ], [ %1755, %1754 ], [ %1757, %1756 ], [ %1759, %1758 ], [ %1762, %1760 ], [ %761, %1763 ], [ %1773, %1771 ], [ %761, %1774 ], [ %1784, %1779 ]
  store i32 %1786, ptr %386, align 1
  store i32 %528, ptr %388, align 1
  %1787 = load i64, ptr %397, align 1
  %1788 = load i32, ptr %398, align 1
  %1789 = trunc i32 %1788 to i16
  %1790 = getelementptr inbounds nuw i8, ptr %4, i64 %1787
  store i16 %1789, ptr %1790, align 1
  store i16 %1000, ptr %401, align 1
  store i16 12, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 12, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99656 to ptr), align 2
  store i16 1, ptr inttoptr (i64 99660 to ptr), align 2
  store i16 106, ptr inttoptr (i64 99664 to ptr), align 2
  %1791 = load i16, ptr %1144, align 1
  %1792 = zext i16 %1791 to i32
  store i32 %1792, ptr %5, align 1
  store i32 1, ptr %6, align 1
  %1793 = zext i32 %1607 to i64
  switch i64 %1151, label %1816 [
    i64 0, label %1817
    i64 1, label %1829
    i64 2, label %1841
    i64 3, label %1853
    i64 4, label %1865
    i64 5, label %1877
    i64 6, label %1794
    i64 7, label %1805
  ]

1794:                                             ; preds = %__block_stub_0.21.exit
  %1795 = and i32 %1147, 15
  %1796 = trunc nuw nsw i32 %1795 to i8
  switch i8 %1796, label %1797 [
    i8 0, label %1891
    i8 1, label %1802
  ]

1797:                                             ; preds = %1794
  %1798 = add nsw i32 %1795, -1
  %1799 = zext nneg i32 %1798 to i64
  %1800 = shl nuw nsw i64 %1793, %1799
  %1801 = trunc i64 %1800 to i32
  br label %1802

1802:                                             ; preds = %1797, %1794
  %1803 = phi i32 [ %1801, %1797 ], [ %1607, %1794 ]
  %1804 = shl i32 %1803, 1
  br label %1891

1805:                                             ; preds = %__block_stub_0.21.exit
  %1806 = and i32 %1147, 15
  %1807 = trunc nuw nsw i32 %1806 to i8
  switch i8 %1807, label %1810 [
    i8 0, label %1912
    i8 1, label %1808
  ]

1808:                                             ; preds = %1805
  %1809 = lshr i32 %1607, 1
  br label %1912

1810:                                             ; preds = %1805
  %1811 = add nsw i32 %1806, -1
  %1812 = zext nneg i32 %1811 to i64
  %1813 = lshr i64 %1793, %1812
  %1814 = lshr i64 %1813, 1
  %1815 = trunc nuw nsw i64 %1814 to i32
  br label %1912

1816:                                             ; preds = %__block_stub_0.21.exit
  unreachable

1817:                                             ; preds = %__block_stub_0.21.exit
  %1818 = add i32 %1607, %1147
  store i32 %1818, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %1819 = load i64, ptr %61, align 1
  %1820 = load i32, ptr %63, align 1
  %1821 = trunc i32 %1820 to i16
  %1822 = getelementptr inbounds nuw i8, ptr %4, i64 %1819
  store i16 %1821, ptr %1822, align 1
  %1823 = load i16, ptr %1613, align 1
  %1824 = zext i16 %1823 to i32
  store i32 %1824, ptr %385, align 1
  %1825 = load i8, ptr %1626, align 1
  %1826 = zext i8 %1825 to i32
  store i32 %1826, ptr %177, align 1
  %1827 = zext i32 %1786 to i64
  %1828 = add i32 %1786, %843
  br label %Handler_0x1a30.exit3.i64

1829:                                             ; preds = %__block_stub_0.21.exit
  %1830 = sub i32 %1607, %1147
  store i32 %1830, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %1831 = load i64, ptr %61, align 1
  %1832 = load i32, ptr %63, align 1
  %1833 = trunc i32 %1832 to i16
  %1834 = getelementptr inbounds nuw i8, ptr %4, i64 %1831
  store i16 %1833, ptr %1834, align 1
  %1835 = load i16, ptr %1613, align 1
  %1836 = zext i16 %1835 to i32
  store i32 %1836, ptr %385, align 1
  %1837 = load i8, ptr %1626, align 1
  %1838 = zext i8 %1837 to i32
  store i32 %1838, ptr %177, align 1
  %1839 = zext i32 %1786 to i64
  %1840 = sub i32 %1786, %843
  br label %Handler_0x1a30.exit3.i64

1841:                                             ; preds = %__block_stub_0.21.exit
  %1842 = and i32 %1607, %1147
  store i32 %1842, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %1843 = load i64, ptr %61, align 1
  %1844 = load i32, ptr %63, align 1
  %1845 = trunc i32 %1844 to i16
  %1846 = getelementptr inbounds nuw i8, ptr %4, i64 %1843
  store i16 %1845, ptr %1846, align 1
  %1847 = load i16, ptr %1613, align 1
  %1848 = zext i16 %1847 to i32
  store i32 %1848, ptr %385, align 1
  %1849 = load i8, ptr %1626, align 1
  %1850 = zext i8 %1849 to i32
  store i32 %1850, ptr %177, align 1
  %1851 = zext i32 %1786 to i64
  %1852 = and i32 %1786, %843
  br label %Handler_0x1a30.exit3.i64

1853:                                             ; preds = %__block_stub_0.21.exit
  %1854 = or i32 %1607, %1147
  store i32 %1854, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %1855 = load i64, ptr %61, align 1
  %1856 = load i32, ptr %63, align 1
  %1857 = trunc i32 %1856 to i16
  %1858 = getelementptr inbounds nuw i8, ptr %4, i64 %1855
  store i16 %1857, ptr %1858, align 1
  %1859 = load i16, ptr %1613, align 1
  %1860 = zext i16 %1859 to i32
  store i32 %1860, ptr %385, align 1
  %1861 = load i8, ptr %1626, align 1
  %1862 = zext i8 %1861 to i32
  store i32 %1862, ptr %177, align 1
  %1863 = zext i32 %1786 to i64
  %1864 = or i32 %1786, %843
  br label %Handler_0x1a30.exit3.i64

1865:                                             ; preds = %__block_stub_0.21.exit
  %1866 = xor i32 %1607, %1147
  store i32 %1866, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %1867 = load i64, ptr %61, align 1
  %1868 = load i32, ptr %63, align 1
  %1869 = trunc i32 %1868 to i16
  %1870 = getelementptr inbounds nuw i8, ptr %4, i64 %1867
  store i16 %1869, ptr %1870, align 1
  %1871 = load i16, ptr %1613, align 1
  %1872 = zext i16 %1871 to i32
  store i32 %1872, ptr %385, align 1
  %1873 = load i8, ptr %1626, align 1
  %1874 = zext i8 %1873 to i32
  store i32 %1874, ptr %177, align 1
  %1875 = zext i32 %1786 to i64
  %1876 = xor i32 %1786, %843
  br label %Handler_0x1a30.exit3.i64

1877:                                             ; preds = %__block_stub_0.21.exit
  %1878 = and i32 %1607, 65535
  %1879 = xor i32 %1878, 65535
  store i32 %1879, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %1880 = load i64, ptr %61, align 1
  %1881 = load i32, ptr %63, align 1
  %1882 = trunc i32 %1881 to i16
  %1883 = getelementptr inbounds nuw i8, ptr %4, i64 %1880
  store i16 %1882, ptr %1883, align 1
  %1884 = load i16, ptr %1613, align 1
  %1885 = zext i16 %1884 to i32
  store i32 %1885, ptr %385, align 1
  %1886 = load i8, ptr %1626, align 1
  %1887 = zext i8 %1886 to i32
  store i32 %1887, ptr %177, align 1
  %1888 = zext i32 %1786 to i64
  %1889 = and i32 %1786, 65535
  %1890 = xor i32 %1889, 65535
  br label %Handler_0x1a30.exit3.i64

1891:                                             ; preds = %1802, %1794
  %1892 = phi i32 [ %1607, %1794 ], [ %1804, %1802 ]
  store i32 %1892, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %1893 = load i64, ptr %61, align 1
  %1894 = load i32, ptr %63, align 1
  %1895 = trunc i32 %1894 to i16
  %1896 = getelementptr inbounds nuw i8, ptr %4, i64 %1893
  store i16 %1895, ptr %1896, align 1
  %1897 = load i16, ptr %1613, align 1
  %1898 = zext i16 %1897 to i32
  store i32 %1898, ptr %385, align 1
  %1899 = load i8, ptr %1626, align 1
  %1900 = zext i8 %1899 to i32
  store i32 %1900, ptr %177, align 1
  %1901 = zext i32 %1786 to i64
  %1902 = and i32 %843, 15
  %1903 = trunc nuw nsw i32 %1902 to i8
  switch i8 %1903, label %1904 [
    i8 0, label %Handler_0x1a30.exit3.i64
    i8 1, label %1909
  ]

1904:                                             ; preds = %1891
  %1905 = add nsw i32 %1902, -1
  %1906 = zext nneg i32 %1905 to i64
  %1907 = shl nuw nsw i64 %1901, %1906
  %1908 = trunc i64 %1907 to i32
  br label %1909

1909:                                             ; preds = %1904, %1891
  %1910 = phi i32 [ %1908, %1904 ], [ %1786, %1891 ]
  %1911 = shl i32 %1910, 1
  br label %Handler_0x1a30.exit3.i64

1912:                                             ; preds = %1810, %1808, %1805
  %1913 = phi i32 [ %1815, %1810 ], [ %1607, %1805 ], [ %1809, %1808 ]
  store i32 %1913, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %1914 = load i64, ptr %61, align 1
  %1915 = load i32, ptr %63, align 1
  %1916 = trunc i32 %1915 to i16
  %1917 = getelementptr inbounds nuw i8, ptr %4, i64 %1914
  store i16 %1916, ptr %1917, align 1
  %1918 = load i16, ptr %1613, align 1
  %1919 = zext i16 %1918 to i32
  store i32 %1919, ptr %385, align 1
  %1920 = load i8, ptr %1626, align 1
  %1921 = zext i8 %1920 to i32
  store i32 %1921, ptr %177, align 1
  %1922 = zext i32 %1786 to i64
  %1923 = and i32 %843, 15
  %1924 = trunc nuw nsw i32 %1923 to i8
  switch i8 %1924, label %1927 [
    i8 0, label %Handler_0x1a30.exit3.i64
    i8 1, label %1925
  ]

1925:                                             ; preds = %1912
  %1926 = lshr i32 %1786, 1
  br label %Handler_0x1a30.exit3.i64

1927:                                             ; preds = %1912
  %1928 = add nsw i32 %1923, -1
  %1929 = zext nneg i32 %1928 to i64
  %1930 = lshr i64 %1922, %1929
  %1931 = lshr i64 %1930, 1
  %1932 = trunc nuw nsw i64 %1931 to i32
  br label %Handler_0x1a30.exit3.i64

Handler_0x1a30.exit3.i64:                         ; preds = %1927, %1925, %1912, %1909, %1891, %1877, %1865, %1853, %1841, %1829, %1817
  %1933 = phi i64 [ %1922, %1925 ], [ %1827, %1817 ], [ %1839, %1829 ], [ %1851, %1841 ], [ %1863, %1853 ], [ %1875, %1865 ], [ %1888, %1877 ], [ %1901, %1891 ], [ %1901, %1909 ], [ %1922, %1912 ], [ %1922, %1927 ]
  %1934 = phi i32 [ %1921, %1925 ], [ %1826, %1817 ], [ %1838, %1829 ], [ %1850, %1841 ], [ %1862, %1853 ], [ %1874, %1865 ], [ %1887, %1877 ], [ %1900, %1891 ], [ %1900, %1909 ], [ %1921, %1912 ], [ %1921, %1927 ]
  %1935 = phi i32 [ %1913, %1925 ], [ %1818, %1817 ], [ %1830, %1829 ], [ %1842, %1841 ], [ %1854, %1853 ], [ %1866, %1865 ], [ %1879, %1877 ], [ %1892, %1891 ], [ %1892, %1909 ], [ %1913, %1912 ], [ %1913, %1927 ]
  %1936 = phi i32 [ %1926, %1925 ], [ %1828, %1817 ], [ %1840, %1829 ], [ %1852, %1841 ], [ %1864, %1853 ], [ %1876, %1865 ], [ %1890, %1877 ], [ %1786, %1891 ], [ %1911, %1909 ], [ %1786, %1912 ], [ %1932, %1927 ]
  %1937 = zext i8 %1669 to i64
  %1938 = getelementptr i8, ptr %1625, i64 %1937
  %1939 = load i8, ptr %1938, align 1
  %1940 = zext i8 %1939 to i32
  store i32 %1940, ptr %229, align 1
  %1941 = zext i32 %1936 to i64
  switch i64 %1010, label %1977 [
    i64 0, label %1942
    i64 1, label %1944
    i64 2, label %1946
    i64 3, label %1948
    i64 4, label %1950
    i64 5, label %1952
    i64 6, label %1955
    i64 7, label %1966
  ]

1942:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1943 = add i32 %1936, %843
  br label %Handler_0x1a30.exit4.i65

1944:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1945 = sub i32 %1936, %843
  br label %Handler_0x1a30.exit4.i65

1946:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1947 = and i32 %1936, %843
  br label %Handler_0x1a30.exit4.i65

1948:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1949 = or i32 %1936, %843
  br label %Handler_0x1a30.exit4.i65

1950:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1951 = xor i32 %1936, %843
  br label %Handler_0x1a30.exit4.i65

1952:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1953 = and i32 %1936, 65535
  %1954 = xor i32 %1953, 65535
  br label %Handler_0x1a30.exit4.i65

1955:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1956 = and i32 %843, 15
  %1957 = trunc nuw nsw i32 %1956 to i8
  switch i8 %1957, label %1958 [
    i8 0, label %Handler_0x1a30.exit4.i65
    i8 1, label %1963
  ]

1958:                                             ; preds = %1955
  %1959 = add nsw i32 %1956, -1
  %1960 = zext nneg i32 %1959 to i64
  %1961 = shl nuw nsw i64 %1941, %1960
  %1962 = trunc i64 %1961 to i32
  br label %1963

1963:                                             ; preds = %1958, %1955
  %1964 = phi i32 [ %1962, %1958 ], [ %1936, %1955 ]
  %1965 = shl i32 %1964, 1
  br label %Handler_0x1a30.exit4.i65

1966:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1967 = and i32 %843, 15
  %1968 = trunc nuw nsw i32 %1967 to i8
  switch i8 %1968, label %1971 [
    i8 0, label %Handler_0x1a30.exit4.i65
    i8 1, label %1969
  ]

1969:                                             ; preds = %1966
  %1970 = lshr i32 %1936, 1
  br label %Handler_0x1a30.exit4.i65

1971:                                             ; preds = %1966
  %1972 = add nsw i32 %1967, -1
  %1973 = zext nneg i32 %1972 to i64
  %1974 = lshr i64 %1941, %1973
  %1975 = lshr i64 %1974, 1
  %1976 = trunc nuw nsw i64 %1975 to i32
  br label %Handler_0x1a30.exit4.i65

1977:                                             ; preds = %Handler_0x1a30.exit3.i64
  unreachable

Handler_0x1a30.exit4.i65:                         ; preds = %1971, %1969, %1966, %1963, %1955, %1952, %1950, %1948, %1946, %1944, %1942
  %1978 = phi i32 [ %1970, %1969 ], [ %1943, %1942 ], [ %1945, %1944 ], [ %1947, %1946 ], [ %1949, %1948 ], [ %1951, %1950 ], [ %1954, %1952 ], [ %1936, %1955 ], [ %1965, %1963 ], [ %1936, %1966 ], [ %1976, %1971 ]
  store i32 %1978, ptr %228, align 1
  %1979 = zext i32 %1749 to i64
  switch i64 %1712, label %2015 [
    i64 0, label %1980
    i64 1, label %1982
    i64 2, label %1984
    i64 3, label %1986
    i64 4, label %1988
    i64 5, label %1990
    i64 6, label %1993
    i64 7, label %2004
  ]

1980:                                             ; preds = %Handler_0x1a30.exit4.i65
  %1981 = add i32 %1978, %1749
  br label %Handler_0x1a30.exit5.i66

1982:                                             ; preds = %Handler_0x1a30.exit4.i65
  %1983 = sub i32 %1749, %1978
  br label %Handler_0x1a30.exit5.i66

1984:                                             ; preds = %Handler_0x1a30.exit4.i65
  %1985 = and i32 %1978, %1749
  br label %Handler_0x1a30.exit5.i66

1986:                                             ; preds = %Handler_0x1a30.exit4.i65
  %1987 = or i32 %1978, %1749
  br label %Handler_0x1a30.exit5.i66

1988:                                             ; preds = %Handler_0x1a30.exit4.i65
  %1989 = xor i32 %1978, %1749
  br label %Handler_0x1a30.exit5.i66

1990:                                             ; preds = %Handler_0x1a30.exit4.i65
  %1991 = and i32 %1749, 65535
  %1992 = xor i32 %1991, 65535
  br label %Handler_0x1a30.exit5.i66

1993:                                             ; preds = %Handler_0x1a30.exit4.i65
  %1994 = and i32 %1978, 15
  %1995 = trunc nuw nsw i32 %1994 to i8
  switch i8 %1995, label %1996 [
    i8 0, label %Handler_0x1a30.exit5.i66
    i8 1, label %2001
  ]

1996:                                             ; preds = %1993
  %1997 = add nsw i32 %1994, -1
  %1998 = zext nneg i32 %1997 to i64
  %1999 = shl nuw nsw i64 %1979, %1998
  %2000 = trunc i64 %1999 to i32
  br label %2001

2001:                                             ; preds = %1996, %1993
  %2002 = phi i32 [ %2000, %1996 ], [ %1749, %1993 ]
  %2003 = shl i32 %2002, 1
  br label %Handler_0x1a30.exit5.i66

2004:                                             ; preds = %Handler_0x1a30.exit4.i65
  %2005 = and i32 %1978, 15
  %2006 = trunc nuw nsw i32 %2005 to i8
  switch i8 %2006, label %2009 [
    i8 0, label %Handler_0x1a30.exit5.i66
    i8 1, label %2007
  ]

2007:                                             ; preds = %2004
  %2008 = lshr i32 %1749, 1
  br label %Handler_0x1a30.exit5.i66

2009:                                             ; preds = %2004
  %2010 = add nsw i32 %2005, -1
  %2011 = zext nneg i32 %2010 to i64
  %2012 = lshr i64 %1979, %2011
  %2013 = lshr i64 %2012, 1
  %2014 = trunc nuw nsw i64 %2013 to i32
  br label %Handler_0x1a30.exit5.i66

2015:                                             ; preds = %Handler_0x1a30.exit4.i65
  unreachable

Handler_0x1a30.exit5.i66:                         ; preds = %2009, %2007, %2004, %2001, %1993, %1990, %1988, %1986, %1984, %1982, %1980
  %2016 = phi i32 [ %2008, %2007 ], [ %1981, %1980 ], [ %1983, %1982 ], [ %1985, %1984 ], [ %1987, %1986 ], [ %1989, %1988 ], [ %1992, %1990 ], [ %1749, %1993 ], [ %2003, %2001 ], [ %1749, %2004 ], [ %2014, %2009 ]
  store i32 %2016, ptr %129, align 1
  store i32 %70, ptr %68, align 1
  store i32 2, ptr %187, align 1
  switch i64 %1151, label %2052 [
    i64 0, label %2017
    i64 1, label %2019
    i64 2, label %2021
    i64 3, label %2023
    i64 4, label %2025
    i64 5, label %2027
    i64 6, label %2030
    i64 7, label %2041
  ]

2017:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2018 = add i32 %1786, %843
  br label %Handler_0x1a30.exit6.i67

2019:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2020 = sub i32 %1786, %843
  br label %Handler_0x1a30.exit6.i67

2021:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2022 = and i32 %1786, %843
  br label %Handler_0x1a30.exit6.i67

2023:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2024 = or i32 %1786, %843
  br label %Handler_0x1a30.exit6.i67

2025:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2026 = xor i32 %1786, %843
  br label %Handler_0x1a30.exit6.i67

2027:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2028 = and i32 %1786, 65535
  %2029 = xor i32 %2028, 65535
  br label %Handler_0x1a30.exit6.i67

2030:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2031 = and i32 %843, 15
  %2032 = trunc nuw nsw i32 %2031 to i8
  switch i8 %2032, label %2033 [
    i8 0, label %Handler_0x1a30.exit6.i67
    i8 1, label %2038
  ]

2033:                                             ; preds = %2030
  %2034 = add nsw i32 %2031, -1
  %2035 = zext nneg i32 %2034 to i64
  %2036 = shl nuw nsw i64 %1933, %2035
  %2037 = trunc i64 %2036 to i32
  br label %2038

2038:                                             ; preds = %2033, %2030
  %2039 = phi i32 [ %2037, %2033 ], [ %1786, %2030 ]
  %2040 = shl i32 %2039, 1
  br label %Handler_0x1a30.exit6.i67

2041:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2042 = and i32 %843, 15
  %2043 = trunc nuw nsw i32 %2042 to i8
  switch i8 %2043, label %2046 [
    i8 0, label %Handler_0x1a30.exit6.i67
    i8 1, label %2044
  ]

2044:                                             ; preds = %2041
  %2045 = lshr i32 %1786, 1
  br label %Handler_0x1a30.exit6.i67

2046:                                             ; preds = %2041
  %2047 = add nsw i32 %2042, -1
  %2048 = zext nneg i32 %2047 to i64
  %2049 = lshr i64 %1933, %2048
  %2050 = lshr i64 %2049, 1
  %2051 = trunc nuw nsw i64 %2050 to i32
  br label %Handler_0x1a30.exit6.i67

2052:                                             ; preds = %Handler_0x1a30.exit5.i66
  unreachable

Handler_0x1a30.exit6.i67:                         ; preds = %2046, %2044, %2041, %2038, %2030, %2027, %2025, %2023, %2021, %2019, %2017
  %2053 = phi i32 [ %2045, %2044 ], [ %2018, %2017 ], [ %2020, %2019 ], [ %2022, %2021 ], [ %2024, %2023 ], [ %2026, %2025 ], [ %2029, %2027 ], [ %1786, %2030 ], [ %2040, %2038 ], [ %1786, %2041 ], [ %2051, %2046 ]
  store i32 %2053, ptr %386, align 1
  store i32 %528, ptr %388, align 1
  %2054 = load i64, ptr %397, align 1
  %2055 = load i32, ptr %398, align 1
  %2056 = trunc i32 %2055 to i16
  %2057 = getelementptr inbounds nuw i8, ptr %4, i64 %2054
  store i16 %2056, ptr %2057, align 1
  %2058 = load i32, ptr %169, align 1
  %2059 = icmp ult i32 %2058, %1190
  br i1 %2059, label %__block_stub_0.3.exit, label %inst_0x1dba.i7.i68

inst_0x1dba.i7.i68:                               ; preds = %Handler_0x1a30.exit6.i67
  tail call void @exit(i32 1) #3
  unreachable

__block_stub_0.3.exit:                            ; preds = %Handler_0x1a30.exit6.i67
  %2060 = load i64, ptr %61, align 1
  %2061 = load i32, ptr %408, align 1
  %2062 = trunc i32 %2061 to i16
  %2063 = getelementptr inbounds nuw i8, ptr %4, i64 %2060
  store i16 %2062, ptr %2063, align 1
  store i16 2, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 15, ptr inttoptr (i64 99656 to ptr), align 2
  store i16 4, ptr inttoptr (i64 99660 to ptr), align 2
  store i16 15, ptr inttoptr (i64 99664 to ptr), align 2
  %2064 = load i16, ptr %1144, align 1
  %2065 = zext i16 %2064 to i32
  store i32 %2065, ptr %5, align 1
  store i32 4, ptr %6, align 1
  %2066 = zext i32 %1935 to i64
  switch i64 %1151, label %2089 [
    i64 0, label %2090
    i64 1, label %2099
    i64 2, label %2108
    i64 3, label %2117
    i64 4, label %2126
    i64 5, label %2135
    i64 6, label %2067
    i64 7, label %2078
  ]

2067:                                             ; preds = %__block_stub_0.3.exit
  %2068 = and i32 %1147, 15
  %2069 = trunc nuw nsw i32 %2068 to i8
  switch i8 %2069, label %2070 [
    i8 0, label %2146
    i8 1, label %2075
  ]

2070:                                             ; preds = %2067
  %2071 = add nsw i32 %2068, -1
  %2072 = zext nneg i32 %2071 to i64
  %2073 = shl nuw nsw i64 %2066, %2072
  %2074 = trunc i64 %2073 to i32
  br label %2075

2075:                                             ; preds = %2070, %2067
  %2076 = phi i32 [ %2074, %2070 ], [ %1935, %2067 ]
  %2077 = shl i32 %2076, 1
  br label %2146

2078:                                             ; preds = %__block_stub_0.3.exit
  %2079 = and i32 %1147, 15
  %2080 = trunc nuw nsw i32 %2079 to i8
  switch i8 %2080, label %2083 [
    i8 0, label %2165
    i8 1, label %2081
  ]

2081:                                             ; preds = %2078
  %2082 = lshr i32 %1935, 1
  br label %2165

2083:                                             ; preds = %2078
  %2084 = add nsw i32 %2079, -1
  %2085 = zext nneg i32 %2084 to i64
  %2086 = lshr i64 %2066, %2085
  %2087 = lshr i64 %2086, 1
  %2088 = trunc nuw nsw i64 %2087 to i32
  br label %2165

2089:                                             ; preds = %__block_stub_0.3.exit
  unreachable

2090:                                             ; preds = %__block_stub_0.3.exit
  %2091 = add i32 %1935, %1147
  store i32 %2091, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2092 = load i64, ptr %61, align 1
  %2093 = load i32, ptr %63, align 1
  %2094 = trunc i32 %2093 to i16
  %2095 = getelementptr inbounds nuw i8, ptr %4, i64 %2092
  store i16 %2094, ptr %2095, align 1
  store i32 0, ptr %67, align 1
  %2096 = load i16, ptr %409, align 1
  %2097 = zext i16 %2096 to i32
  store i32 %2097, ptr %122, align 1
  store i32 15, ptr %123, align 1
  store i32 %1006, ptr %124, align 1
  %2098 = add i32 %2016, %1007
  br label %Handler_0x1a30.exit1.i73

2099:                                             ; preds = %__block_stub_0.3.exit
  %2100 = sub i32 %1935, %1147
  store i32 %2100, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2101 = load i64, ptr %61, align 1
  %2102 = load i32, ptr %63, align 1
  %2103 = trunc i32 %2102 to i16
  %2104 = getelementptr inbounds nuw i8, ptr %4, i64 %2101
  store i16 %2103, ptr %2104, align 1
  store i32 0, ptr %67, align 1
  %2105 = load i16, ptr %409, align 1
  %2106 = zext i16 %2105 to i32
  store i32 %2106, ptr %122, align 1
  store i32 15, ptr %123, align 1
  store i32 %1006, ptr %124, align 1
  %2107 = sub i32 %2016, %1007
  br label %Handler_0x1a30.exit1.i73

2108:                                             ; preds = %__block_stub_0.3.exit
  %2109 = and i32 %1935, %1147
  store i32 %2109, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2110 = load i64, ptr %61, align 1
  %2111 = load i32, ptr %63, align 1
  %2112 = trunc i32 %2111 to i16
  %2113 = getelementptr inbounds nuw i8, ptr %4, i64 %2110
  store i16 %2112, ptr %2113, align 1
  store i32 0, ptr %67, align 1
  %2114 = load i16, ptr %409, align 1
  %2115 = zext i16 %2114 to i32
  store i32 %2115, ptr %122, align 1
  store i32 15, ptr %123, align 1
  store i32 %1006, ptr %124, align 1
  %2116 = and i32 %2016, %1007
  br label %Handler_0x1a30.exit1.i73

2117:                                             ; preds = %__block_stub_0.3.exit
  %2118 = or i32 %1935, %1147
  store i32 %2118, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2119 = load i64, ptr %61, align 1
  %2120 = load i32, ptr %63, align 1
  %2121 = trunc i32 %2120 to i16
  %2122 = getelementptr inbounds nuw i8, ptr %4, i64 %2119
  store i16 %2121, ptr %2122, align 1
  store i32 0, ptr %67, align 1
  %2123 = load i16, ptr %409, align 1
  %2124 = zext i16 %2123 to i32
  store i32 %2124, ptr %122, align 1
  store i32 15, ptr %123, align 1
  store i32 %1006, ptr %124, align 1
  %2125 = or i32 %2016, %1007
  br label %Handler_0x1a30.exit1.i73

2126:                                             ; preds = %__block_stub_0.3.exit
  %2127 = xor i32 %1935, %1147
  store i32 %2127, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2128 = load i64, ptr %61, align 1
  %2129 = load i32, ptr %63, align 1
  %2130 = trunc i32 %2129 to i16
  %2131 = getelementptr inbounds nuw i8, ptr %4, i64 %2128
  store i16 %2130, ptr %2131, align 1
  store i32 0, ptr %67, align 1
  %2132 = load i16, ptr %409, align 1
  %2133 = zext i16 %2132 to i32
  store i32 %2133, ptr %122, align 1
  store i32 15, ptr %123, align 1
  store i32 %1006, ptr %124, align 1
  %2134 = xor i32 %2016, %1007
  br label %Handler_0x1a30.exit1.i73

2135:                                             ; preds = %__block_stub_0.3.exit
  %2136 = and i32 %1935, 65535
  %2137 = xor i32 %2136, 65535
  store i32 %2137, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2138 = load i64, ptr %61, align 1
  %2139 = load i32, ptr %63, align 1
  %2140 = trunc i32 %2139 to i16
  %2141 = getelementptr inbounds nuw i8, ptr %4, i64 %2138
  store i16 %2140, ptr %2141, align 1
  store i32 0, ptr %67, align 1
  %2142 = load i16, ptr %409, align 1
  %2143 = zext i16 %2142 to i32
  store i32 %2143, ptr %122, align 1
  store i32 15, ptr %123, align 1
  store i32 %1006, ptr %124, align 1
  %2144 = and i32 %2016, 65535
  %2145 = xor i32 %2144, 65535
  br label %Handler_0x1a30.exit1.i73

2146:                                             ; preds = %2075, %2067
  %2147 = phi i32 [ %1935, %2067 ], [ %2077, %2075 ]
  store i32 %2147, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2148 = load i64, ptr %61, align 1
  %2149 = load i32, ptr %63, align 1
  %2150 = trunc i32 %2149 to i16
  %2151 = getelementptr inbounds nuw i8, ptr %4, i64 %2148
  store i16 %2150, ptr %2151, align 1
  store i32 0, ptr %67, align 1
  %2152 = load i16, ptr %409, align 1
  %2153 = zext i16 %2152 to i32
  store i32 %2153, ptr %122, align 1
  store i32 15, ptr %123, align 1
  store i32 %1006, ptr %124, align 1
  %2154 = and i32 %1007, 15
  %2155 = trunc nuw nsw i32 %2154 to i8
  switch i8 %2155, label %2156 [
    i8 0, label %Handler_0x1a30.exit1.i73
    i8 1, label %2162
  ]

2156:                                             ; preds = %2146
  %2157 = zext i32 %2016 to i64
  %2158 = add nsw i32 %2154, -1
  %2159 = zext nneg i32 %2158 to i64
  %2160 = shl nuw nsw i64 %2157, %2159
  %2161 = trunc i64 %2160 to i32
  br label %2162

2162:                                             ; preds = %2156, %2146
  %2163 = phi i32 [ %2161, %2156 ], [ %2016, %2146 ]
  %2164 = shl i32 %2163, 1
  br label %Handler_0x1a30.exit1.i73

2165:                                             ; preds = %2083, %2081, %2078
  %2166 = phi i32 [ %2088, %2083 ], [ %1935, %2078 ], [ %2082, %2081 ]
  store i32 %2166, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2167 = load i64, ptr %61, align 1
  %2168 = load i32, ptr %63, align 1
  %2169 = trunc i32 %2168 to i16
  %2170 = getelementptr inbounds nuw i8, ptr %4, i64 %2167
  store i16 %2169, ptr %2170, align 1
  store i32 0, ptr %67, align 1
  %2171 = load i16, ptr %409, align 1
  %2172 = zext i16 %2171 to i32
  store i32 %2172, ptr %122, align 1
  store i32 15, ptr %123, align 1
  store i32 %1006, ptr %124, align 1
  %2173 = and i32 %1007, 15
  %2174 = trunc nuw nsw i32 %2173 to i8
  switch i8 %2174, label %2177 [
    i8 0, label %Handler_0x1a30.exit1.i73
    i8 1, label %2175
  ]

2175:                                             ; preds = %2165
  %2176 = lshr i32 %2016, 1
  br label %Handler_0x1a30.exit1.i73

2177:                                             ; preds = %2165
  %2178 = zext i32 %2016 to i64
  %2179 = add nsw i32 %2173, -1
  %2180 = zext nneg i32 %2179 to i64
  %2181 = lshr i64 %2178, %2180
  %2182 = lshr i64 %2181, 1
  %2183 = trunc nuw nsw i64 %2182 to i32
  br label %Handler_0x1a30.exit1.i73

Handler_0x1a30.exit1.i73:                         ; preds = %2177, %2175, %2165, %2162, %2146, %2135, %2126, %2117, %2108, %2099, %2090
  %2184 = phi i32 [ %2172, %2175 ], [ %2097, %2090 ], [ %2106, %2099 ], [ %2115, %2108 ], [ %2124, %2117 ], [ %2133, %2126 ], [ %2143, %2135 ], [ %2153, %2146 ], [ %2153, %2162 ], [ %2172, %2165 ], [ %2172, %2177 ]
  %2185 = phi i32 [ %2166, %2175 ], [ %2091, %2090 ], [ %2100, %2099 ], [ %2109, %2108 ], [ %2118, %2117 ], [ %2127, %2126 ], [ %2137, %2135 ], [ %2147, %2146 ], [ %2147, %2162 ], [ %2166, %2165 ], [ %2166, %2177 ]
  %2186 = phi i32 [ %2176, %2175 ], [ %2098, %2090 ], [ %2107, %2099 ], [ %2116, %2108 ], [ %2125, %2117 ], [ %2134, %2126 ], [ %2145, %2135 ], [ %2016, %2146 ], [ %2164, %2162 ], [ %2016, %2165 ], [ %2183, %2177 ]
  store i32 %2186, ptr %129, align 1
  store i32 %70, ptr %68, align 1
  %2187 = load i32, ptr %173, align 1
  %2188 = icmp ult i32 %2058, %2187
  br i1 %2188, label %__block_stub_0.20.exit, label %inst_0x1dba.i2.i74

inst_0x1dba.i2.i74:                               ; preds = %Handler_0x1a30.exit1.i73
  tail call void @exit(i32 1) #3
  unreachable

__block_stub_0.20.exit:                           ; preds = %Handler_0x1a30.exit1.i73
  %2189 = zext nneg i32 %1934 to i64
  %2190 = load i64, ptr %180, align 1
  %2191 = getelementptr i8, ptr %4, i64 %2190
  %2192 = getelementptr i8, ptr %2191, i64 %2189
  %2193 = load i8, ptr %2192, align 1
  %2194 = zext i8 %2193 to i32
  store i32 %2194, ptr %186, align 1
  %2195 = load i32, ptr %321, align 1
  %2196 = and i32 %2195, 255
  %2197 = load i16, ptr %324, align 1
  %2198 = icmp eq i16 %2197, 0
  %2199 = zext i1 %2198 to i8
  store i8 %2199, ptr %328, align 1
  %2200 = load i32, ptr %324, align 1
  %2201 = lshr i32 %2200, 15
  %2202 = trunc i32 %2201 to i8
  %2203 = and i8 %2202, 1
  store i8 %2203, ptr %333, align 1
  store i32 %2196, ptr %321, align 1
  %2204 = load i32, ptr %334, align 1
  %2205 = trunc i32 %2204 to i16
  store i16 %2205, ptr %410, align 1
  %2206 = load i16, ptr %1144, align 1
  %2207 = zext i16 %2206 to i32
  store i32 %2207, ptr %5, align 1
  %2208 = zext i32 %2185 to i64
  switch i64 %1151, label %2245 [
    i64 0, label %2246
    i64 1, label %2256
    i64 2, label %2266
    i64 3, label %2275
    i64 4, label %2284
    i64 5, label %2292
    i64 6, label %2209
    i64 7, label %2227
  ]

2209:                                             ; preds = %__block_stub_0.20.exit
  %2210 = and i32 %1147, 15
  %2211 = trunc nuw nsw i32 %2210 to i8
  switch i8 %2211, label %2301 [
    i8 0, label %.thread
    i8 1, label %.thread186
  ]

.thread186:                                       ; preds = %2209
  %2212 = shl i32 %2185, 1
  %2213 = load i64, ptr %61, align 1
  %2214 = load i32, ptr %63, align 1
  %2215 = trunc i32 %2214 to i16
  %2216 = getelementptr inbounds nuw i8, ptr %4, i64 %2213
  store i16 %2215, ptr %2216, align 1
  store i32 %70, ptr %68, align 1
  %2217 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  %2218 = load i16, ptr %1144, align 1
  %2219 = zext i16 %2218 to i32
  store i32 %2219, ptr %5, align 1
  br label %2315

.thread:                                          ; preds = %2209
  %2220 = load i64, ptr %61, align 1
  %2221 = load i32, ptr %63, align 1
  %2222 = trunc i32 %2221 to i16
  %2223 = getelementptr inbounds nuw i8, ptr %4, i64 %2220
  store i16 %2222, ptr %2223, align 1
  store i32 %70, ptr %68, align 1
  %2224 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  %2225 = load i16, ptr %1144, align 1
  %2226 = zext i16 %2225 to i32
  store i32 %2226, ptr %5, align 1
  br label %Handler_0x1d90.exit.i81

2227:                                             ; preds = %__block_stub_0.20.exit
  %2228 = and i32 %1147, 15
  %2229 = trunc nuw nsw i32 %2228 to i8
  switch i8 %2229, label %2319 [
    i8 0, label %.thread187
    i8 1, label %.thread189
  ]

.thread187:                                       ; preds = %2227
  %2230 = load i64, ptr %61, align 1
  %2231 = load i32, ptr %63, align 1
  %2232 = trunc i32 %2231 to i16
  %2233 = getelementptr inbounds nuw i8, ptr %4, i64 %2230
  store i16 %2232, ptr %2233, align 1
  store i32 %70, ptr %68, align 1
  %2234 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  %2235 = load i16, ptr %1144, align 1
  %2236 = zext i16 %2235 to i32
  store i32 %2236, ptr %5, align 1
  br label %Handler_0x1d90.exit.i81

.thread189:                                       ; preds = %2227
  %2237 = lshr i32 %2185, 2
  %2238 = load i64, ptr %61, align 1
  %2239 = load i32, ptr %63, align 1
  %2240 = trunc i32 %2239 to i16
  %2241 = getelementptr inbounds nuw i8, ptr %4, i64 %2238
  store i16 %2240, ptr %2241, align 1
  store i32 %70, ptr %68, align 1
  %2242 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  %2243 = load i16, ptr %1144, align 1
  %2244 = zext i16 %2243 to i32
  store i32 %2244, ptr %5, align 1
  br label %Handler_0x1d90.exit.i81

2245:                                             ; preds = %__block_stub_0.20.exit
  unreachable

2246:                                             ; preds = %__block_stub_0.20.exit
  %2247 = load i64, ptr %61, align 1
  %2248 = load i32, ptr %63, align 1
  %2249 = trunc i32 %2248 to i16
  %2250 = getelementptr inbounds nuw i8, ptr %4, i64 %2247
  store i16 %2249, ptr %2250, align 1
  %2251 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  %2252 = load i16, ptr %1144, align 1
  %2253 = zext i16 %2252 to i32
  store i32 %2253, ptr %5, align 1
  %2254 = shl i32 %1147, 1
  %2255 = add i32 %2185, %2254
  br label %Handler_0x1d90.exit.i81

2256:                                             ; preds = %__block_stub_0.20.exit
  %2257 = load i64, ptr %61, align 1
  %2258 = load i32, ptr %63, align 1
  %2259 = trunc i32 %2258 to i16
  %2260 = getelementptr inbounds nuw i8, ptr %4, i64 %2257
  store i16 %2259, ptr %2260, align 1
  store i32 %70, ptr %68, align 1
  %2261 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  %2262 = load i16, ptr %1144, align 1
  %2263 = zext i16 %2262 to i32
  store i32 %2263, ptr %5, align 1
  %2264 = shl i32 %1147, 1
  %2265 = sub i32 %2185, %2264
  br label %Handler_0x1d90.exit.i81

2266:                                             ; preds = %__block_stub_0.20.exit
  %2267 = and i32 %2185, %1147
  %2268 = load i64, ptr %61, align 1
  %2269 = load i32, ptr %63, align 1
  %2270 = trunc i32 %2269 to i16
  %2271 = getelementptr inbounds nuw i8, ptr %4, i64 %2268
  store i16 %2270, ptr %2271, align 1
  store i32 %70, ptr %68, align 1
  %2272 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  %2273 = load i16, ptr %1144, align 1
  %2274 = zext i16 %2273 to i32
  store i32 %2274, ptr %5, align 1
  br label %Handler_0x1d90.exit.i81

2275:                                             ; preds = %__block_stub_0.20.exit
  %2276 = or i32 %2185, %1147
  %2277 = load i64, ptr %61, align 1
  %2278 = load i32, ptr %63, align 1
  %2279 = trunc i32 %2278 to i16
  %2280 = getelementptr inbounds nuw i8, ptr %4, i64 %2277
  store i16 %2279, ptr %2280, align 1
  store i32 %70, ptr %68, align 1
  %2281 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  %2282 = load i16, ptr %1144, align 1
  %2283 = zext i16 %2282 to i32
  store i32 %2283, ptr %5, align 1
  br label %Handler_0x1d90.exit.i81

2284:                                             ; preds = %__block_stub_0.20.exit
  %2285 = load i64, ptr %61, align 1
  %2286 = load i32, ptr %63, align 1
  %2287 = trunc i32 %2286 to i16
  %2288 = getelementptr inbounds nuw i8, ptr %4, i64 %2285
  store i16 %2287, ptr %2288, align 1
  store i32 %70, ptr %68, align 1
  %2289 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  %2290 = load i16, ptr %1144, align 1
  %2291 = zext i16 %2290 to i32
  store i32 %2291, ptr %5, align 1
  br label %Handler_0x1d90.exit.i81

2292:                                             ; preds = %__block_stub_0.20.exit
  %2293 = and i32 %2185, 65535
  %2294 = load i64, ptr %61, align 1
  %2295 = load i32, ptr %63, align 1
  %2296 = trunc i32 %2295 to i16
  %2297 = getelementptr inbounds nuw i8, ptr %4, i64 %2294
  store i16 %2296, ptr %2297, align 1
  store i32 %70, ptr %68, align 1
  %2298 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  %2299 = load i16, ptr %1144, align 1
  %2300 = zext i16 %2299 to i32
  store i32 %2300, ptr %5, align 1
  br label %Handler_0x1d90.exit.i81

2301:                                             ; preds = %2209
  %2302 = add nsw i32 %2210, -1
  %2303 = zext nneg i32 %2302 to i64
  %2304 = shl nuw nsw i64 %2208, %2303
  %2305 = shl nuw i64 %2304, 1
  %2306 = load i64, ptr %61, align 1
  %2307 = load i32, ptr %63, align 1
  %2308 = trunc i32 %2307 to i16
  %2309 = getelementptr inbounds nuw i8, ptr %4, i64 %2306
  store i16 %2308, ptr %2309, align 1
  store i32 %70, ptr %68, align 1
  %2310 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  %2311 = load i16, ptr %1144, align 1
  %2312 = zext i16 %2311 to i32
  store i32 %2312, ptr %5, align 1
  %2313 = shl i64 %2305, %2303
  %2314 = trunc i64 %2313 to i32
  br label %2315

2315:                                             ; preds = %2301, %.thread186
  %2316 = phi i32 [ %2310, %2301 ], [ %2217, %.thread186 ]
  %2317 = phi i32 [ %2314, %2301 ], [ %2212, %.thread186 ]
  %2318 = shl i32 %2317, 1
  br label %Handler_0x1d90.exit.i81

2319:                                             ; preds = %2227
  %2320 = add nsw i32 %2228, -1
  %2321 = zext nneg i32 %2320 to i64
  %2322 = lshr i64 %2208, %2321
  %2323 = lshr i64 %2322, 1
  %2324 = load i64, ptr %61, align 1
  %2325 = load i32, ptr %63, align 1
  %2326 = trunc i32 %2325 to i16
  %2327 = getelementptr inbounds nuw i8, ptr %4, i64 %2324
  store i16 %2326, ptr %2327, align 1
  store i32 %70, ptr %68, align 1
  %2328 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  %2329 = load i16, ptr %1144, align 1
  %2330 = zext i16 %2329 to i32
  store i32 %2330, ptr %5, align 1
  %2331 = lshr i64 %2323, %2321
  %2332 = lshr i64 %2331, 1
  %2333 = trunc nuw nsw i64 %2332 to i32
  br label %Handler_0x1d90.exit.i81

Handler_0x1d90.exit.i81:                          ; preds = %2319, %2315, %2292, %2284, %2275, %2266, %2256, %2246, %.thread189, %.thread187, %.thread
  %2334 = phi i32 [ %2242, %.thread189 ], [ %2251, %2246 ], [ %2261, %2256 ], [ %2272, %2266 ], [ %2281, %2275 ], [ %2289, %2284 ], [ %2298, %2292 ], [ %2234, %.thread187 ], [ %2316, %2315 ], [ %2224, %.thread ], [ %2328, %2319 ]
  %2335 = phi i32 [ %2237, %.thread189 ], [ %2255, %2246 ], [ %2265, %2256 ], [ %2267, %2266 ], [ %2276, %2275 ], [ %2185, %2284 ], [ %2293, %2292 ], [ %2185, %.thread187 ], [ %2318, %2315 ], [ %2185, %.thread ], [ %2333, %2319 ]
  %2336 = trunc i32 %2334 to i16
  %2337 = load i64, ptr %61, align 1
  %2338 = load i32, ptr %63, align 1
  %2339 = trunc i32 %2338 to i16
  %2340 = getelementptr inbounds nuw i8, ptr %4, i64 %2337
  store i16 %2339, ptr %2340, align 1
  %2341 = load i16, ptr %412, align 1
  %2342 = zext i16 %2341 to i32
  %2343 = load i32, ptr %127, align 1
  %2344 = zext i32 %2186 to i64
  %2345 = load i64, ptr %413, align 1
  %2346 = add i64 %2345, -6368
  %2347 = tail call i64 @llvm.fshl.i64(i64 %2346, i64 %2346, i64 60)
  switch i64 %2347, label %2383 [
    i64 0, label %2348
    i64 1, label %2350
    i64 2, label %2352
    i64 3, label %2354
    i64 4, label %2356
    i64 5, label %2358
    i64 6, label %2361
    i64 7, label %2372
  ]

2348:                                             ; preds = %Handler_0x1d90.exit.i81
  %2349 = add i32 %2343, %2186
  br label %__block_stub_0.18.exit

2350:                                             ; preds = %Handler_0x1d90.exit.i81
  %2351 = sub i32 %2186, %2343
  br label %__block_stub_0.18.exit

2352:                                             ; preds = %Handler_0x1d90.exit.i81
  %2353 = and i32 %2343, %2186
  br label %__block_stub_0.18.exit

2354:                                             ; preds = %Handler_0x1d90.exit.i81
  %2355 = or i32 %2343, %2186
  br label %__block_stub_0.18.exit

2356:                                             ; preds = %Handler_0x1d90.exit.i81
  %2357 = xor i32 %2343, %2186
  br label %__block_stub_0.18.exit

2358:                                             ; preds = %Handler_0x1d90.exit.i81
  %2359 = and i32 %2186, 65535
  %2360 = xor i32 %2359, 65535
  br label %__block_stub_0.18.exit

2361:                                             ; preds = %Handler_0x1d90.exit.i81
  %2362 = and i32 %2343, 15
  %2363 = trunc nuw nsw i32 %2362 to i8
  switch i8 %2363, label %2364 [
    i8 0, label %__block_stub_0.18.exit
    i8 1, label %2369
  ]

2364:                                             ; preds = %2361
  %2365 = add nsw i32 %2362, -1
  %2366 = zext nneg i32 %2365 to i64
  %2367 = shl nuw nsw i64 %2344, %2366
  %2368 = trunc i64 %2367 to i32
  br label %2369

2369:                                             ; preds = %2364, %2361
  %2370 = phi i32 [ %2368, %2364 ], [ %2186, %2361 ]
  %2371 = shl i32 %2370, 1
  br label %__block_stub_0.18.exit

2372:                                             ; preds = %Handler_0x1d90.exit.i81
  %2373 = and i32 %2343, 15
  %2374 = trunc nuw nsw i32 %2373 to i8
  switch i8 %2374, label %2377 [
    i8 0, label %__block_stub_0.18.exit
    i8 1, label %2375
  ]

2375:                                             ; preds = %2372
  %2376 = lshr i32 %2186, 1
  br label %__block_stub_0.18.exit

2377:                                             ; preds = %2372
  %2378 = add nsw i32 %2373, -1
  %2379 = zext nneg i32 %2378 to i64
  %2380 = lshr i64 %2344, %2379
  %2381 = lshr i64 %2380, 1
  %2382 = trunc nuw nsw i64 %2381 to i32
  br label %__block_stub_0.18.exit

2383:                                             ; preds = %Handler_0x1d90.exit.i81
  unreachable

__block_stub_0.18.exit:                           ; preds = %2377, %2375, %2372, %2369, %2361, %2358, %2356, %2354, %2352, %2350, %2348
  %2384 = phi i32 [ %2376, %2375 ], [ %2349, %2348 ], [ %2351, %2350 ], [ %2353, %2352 ], [ %2355, %2354 ], [ %2357, %2356 ], [ %2360, %2358 ], [ %2186, %2361 ], [ %2371, %2369 ], [ %2186, %2372 ], [ %2382, %2377 ]
  %2385 = load i32, ptr %402, align 1
  %2386 = lshr i32 %2385, 15
  %2387 = trunc i32 %2386 to i8
  %2388 = and i8 %2387, 1
  %2389 = lshr i32 %2385, 16
  %2390 = trunc i32 %2389 to i8
  %2391 = and i8 %2390, 1
  store i16 %2336, ptr %411, align 1
  %2392 = load i16, ptr %1144, align 1
  %2393 = zext i16 %2392 to i32
  store i32 %2393, ptr %5, align 1
  %2394 = zext i32 %2335 to i64
  switch i64 %1151, label %2430 [
    i64 0, label %2395
    i64 1, label %2397
    i64 2, label %2399
    i64 3, label %2401
    i64 4, label %2403
    i64 5, label %2405
    i64 6, label %2408
    i64 7, label %2419
  ]

2395:                                             ; preds = %__block_stub_0.18.exit
  %2396 = add i32 %2335, %1147
  br label %Handler_0x1d90.exit.i85

2397:                                             ; preds = %__block_stub_0.18.exit
  %2398 = sub i32 %2335, %1147
  br label %Handler_0x1d90.exit.i85

2399:                                             ; preds = %__block_stub_0.18.exit
  %2400 = and i32 %2335, %1147
  br label %Handler_0x1d90.exit.i85

2401:                                             ; preds = %__block_stub_0.18.exit
  %2402 = or i32 %2335, %1147
  br label %Handler_0x1d90.exit.i85

2403:                                             ; preds = %__block_stub_0.18.exit
  %2404 = xor i32 %2335, %1147
  br label %Handler_0x1d90.exit.i85

2405:                                             ; preds = %__block_stub_0.18.exit
  %2406 = and i32 %2335, 65535
  %2407 = xor i32 %2406, 65535
  br label %Handler_0x1d90.exit.i85

2408:                                             ; preds = %__block_stub_0.18.exit
  %2409 = and i32 %1147, 15
  %2410 = trunc nuw nsw i32 %2409 to i8
  switch i8 %2410, label %2411 [
    i8 0, label %Handler_0x1d90.exit.i85
    i8 1, label %2416
  ]

2411:                                             ; preds = %2408
  %2412 = add nsw i32 %2409, -1
  %2413 = zext nneg i32 %2412 to i64
  %2414 = shl nuw nsw i64 %2394, %2413
  %2415 = trunc i64 %2414 to i32
  br label %2416

2416:                                             ; preds = %2411, %2408
  %2417 = phi i32 [ %2415, %2411 ], [ %2335, %2408 ]
  %2418 = shl i32 %2417, 1
  br label %Handler_0x1d90.exit.i85

2419:                                             ; preds = %__block_stub_0.18.exit
  %2420 = and i32 %1147, 15
  %2421 = trunc nuw nsw i32 %2420 to i8
  switch i8 %2421, label %2424 [
    i8 0, label %Handler_0x1d90.exit.i85
    i8 1, label %2422
  ]

2422:                                             ; preds = %2419
  %2423 = lshr i32 %2335, 1
  br label %Handler_0x1d90.exit.i85

2424:                                             ; preds = %2419
  %2425 = add nsw i32 %2420, -1
  %2426 = zext nneg i32 %2425 to i64
  %2427 = lshr i64 %2394, %2426
  %2428 = lshr i64 %2427, 1
  %2429 = trunc nuw nsw i64 %2428 to i32
  br label %Handler_0x1d90.exit.i85

2430:                                             ; preds = %__block_stub_0.18.exit
  unreachable

Handler_0x1d90.exit.i85:                          ; preds = %2424, %2422, %2419, %2416, %2408, %2405, %2403, %2401, %2399, %2397, %2395
  %2431 = phi i32 [ %2423, %2422 ], [ %2396, %2395 ], [ %2398, %2397 ], [ %2400, %2399 ], [ %2402, %2401 ], [ %2404, %2403 ], [ %2407, %2405 ], [ %2335, %2408 ], [ %2418, %2416 ], [ %2335, %2419 ], [ %2429, %2424 ]
  store i32 %2431, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2432 = load i64, ptr %61, align 1
  %2433 = load i32, ptr %63, align 1
  %2434 = trunc i32 %2433 to i16
  %2435 = getelementptr inbounds nuw i8, ptr %4, i64 %2432
  store i16 %2434, ptr %2435, align 1
  store i32 0, ptr %67, align 1
  %2436 = load i16, ptr %414, align 1
  %2437 = zext i16 %2436 to i32
  store i32 %2437, ptr %122, align 1
  store i32 0, ptr %123, align 1
  store i32 %2342, ptr %404, align 1
  store i32 %1006, ptr %124, align 1
  %2438 = zext i32 %2384 to i64
  %2439 = load i64, ptr %405, align 1
  %2440 = add i64 %2439, -6368
  %2441 = tail call i64 @llvm.fshl.i64(i64 %2440, i64 %2440, i64 60)
  switch i64 %2441, label %2477 [
    i64 0, label %2442
    i64 1, label %2444
    i64 2, label %2446
    i64 3, label %2448
    i64 4, label %2450
    i64 5, label %2452
    i64 6, label %2455
    i64 7, label %2466
  ]

2442:                                             ; preds = %Handler_0x1d90.exit.i85
  %2443 = add i32 %2384, %2343
  br label %__block_stub_0.17.exit

2444:                                             ; preds = %Handler_0x1d90.exit.i85
  %2445 = sub i32 %2384, %2343
  br label %__block_stub_0.17.exit

2446:                                             ; preds = %Handler_0x1d90.exit.i85
  %2447 = and i32 %2384, %2343
  br label %__block_stub_0.17.exit

2448:                                             ; preds = %Handler_0x1d90.exit.i85
  %2449 = or i32 %2384, %2343
  br label %__block_stub_0.17.exit

2450:                                             ; preds = %Handler_0x1d90.exit.i85
  %2451 = xor i32 %2384, %2343
  br label %__block_stub_0.17.exit

2452:                                             ; preds = %Handler_0x1d90.exit.i85
  %2453 = and i32 %2384, 65535
  %2454 = xor i32 %2453, 65535
  br label %__block_stub_0.17.exit

2455:                                             ; preds = %Handler_0x1d90.exit.i85
  %2456 = and i32 %2343, 15
  %2457 = trunc nuw nsw i32 %2456 to i8
  switch i8 %2457, label %2458 [
    i8 0, label %__block_stub_0.17.exit
    i8 1, label %2463
  ]

2458:                                             ; preds = %2455
  %2459 = add nsw i32 %2456, -1
  %2460 = zext nneg i32 %2459 to i64
  %2461 = shl nuw nsw i64 %2438, %2460
  %2462 = trunc i64 %2461 to i32
  br label %2463

2463:                                             ; preds = %2458, %2455
  %2464 = phi i32 [ %2462, %2458 ], [ %2384, %2455 ]
  %2465 = shl i32 %2464, 1
  br label %__block_stub_0.17.exit

2466:                                             ; preds = %Handler_0x1d90.exit.i85
  %2467 = and i32 %2343, 15
  %2468 = trunc nuw nsw i32 %2467 to i8
  switch i8 %2468, label %2471 [
    i8 0, label %__block_stub_0.17.exit
    i8 1, label %2469
  ]

2469:                                             ; preds = %2466
  %2470 = lshr i32 %2384, 1
  br label %__block_stub_0.17.exit

2471:                                             ; preds = %2466
  %2472 = add nsw i32 %2467, -1
  %2473 = zext nneg i32 %2472 to i64
  %2474 = lshr i64 %2438, %2473
  %2475 = lshr i64 %2474, 1
  %2476 = trunc nuw nsw i64 %2475 to i32
  br label %__block_stub_0.17.exit

2477:                                             ; preds = %Handler_0x1d90.exit.i85
  unreachable

__block_stub_0.17.exit:                           ; preds = %2471, %2469, %2466, %2463, %2455, %2452, %2450, %2448, %2446, %2444, %2442
  %2478 = phi i32 [ %2470, %2469 ], [ %2443, %2442 ], [ %2445, %2444 ], [ %2447, %2446 ], [ %2449, %2448 ], [ %2451, %2450 ], [ %2454, %2452 ], [ %2384, %2455 ], [ %2465, %2463 ], [ %2384, %2466 ], [ %2476, %2471 ]
  store i32 %2478, ptr %129, align 1
  %2479 = and i32 %2385, 65535
  %2480 = icmp eq i32 %2479, 0
  %2481 = zext i1 %2480 to i8
  store i8 %2481, ptr %328, align 1
  store i8 %2388, ptr %333, align 1
  store i8 %2391, ptr %403, align 1
  store i32 %70, ptr %68, align 1
  store i16 %2336, ptr %410, align 1
  store i16 255, ptr inttoptr (i64 99656 to ptr), align 2
  store i16 2, ptr inttoptr (i64 99660 to ptr), align 2
  store i16 27, ptr inttoptr (i64 99664 to ptr), align 2
  %2482 = load i64, ptr %0, align 1
  %2483 = getelementptr inbounds nuw i8, ptr %4, i64 %2482
  %2484 = load i16, ptr %2483, align 1
  %2485 = zext i16 %2484 to i32
  store i32 %2485, ptr %5, align 1
  store i32 2, ptr %6, align 1
  %2486 = load i32, ptr %7, align 1
  %2487 = zext i32 %2431 to i64
  %2488 = load i64, ptr %12, align 1
  %2489 = add i64 %2488, -6368
  %2490 = tail call i64 @llvm.fshl.i64(i64 %2489, i64 %2489, i64 60)
  switch i64 %2490, label %2526 [
    i64 0, label %2491
    i64 1, label %2493
    i64 2, label %2495
    i64 3, label %2497
    i64 4, label %2499
    i64 5, label %2501
    i64 6, label %2504
    i64 7, label %2515
  ]

2491:                                             ; preds = %__block_stub_0.17.exit
  %2492 = add i32 %2486, %2431
  br label %Handler_0x1a30.exit.i88

2493:                                             ; preds = %__block_stub_0.17.exit
  %2494 = sub i32 %2431, %2486
  br label %Handler_0x1a30.exit.i88

2495:                                             ; preds = %__block_stub_0.17.exit
  %2496 = and i32 %2486, %2431
  br label %Handler_0x1a30.exit.i88

2497:                                             ; preds = %__block_stub_0.17.exit
  %2498 = or i32 %2486, %2431
  br label %Handler_0x1a30.exit.i88

2499:                                             ; preds = %__block_stub_0.17.exit
  %2500 = xor i32 %2486, %2431
  br label %Handler_0x1a30.exit.i88

2501:                                             ; preds = %__block_stub_0.17.exit
  %2502 = and i32 %2431, 65535
  %2503 = xor i32 %2502, 65535
  br label %Handler_0x1a30.exit.i88

2504:                                             ; preds = %__block_stub_0.17.exit
  %2505 = and i32 %2486, 15
  %2506 = trunc nuw nsw i32 %2505 to i8
  switch i8 %2506, label %2507 [
    i8 0, label %Handler_0x1a30.exit.i88
    i8 1, label %2512
  ]

2507:                                             ; preds = %2504
  %2508 = add nsw i32 %2505, -1
  %2509 = zext nneg i32 %2508 to i64
  %2510 = shl nuw nsw i64 %2487, %2509
  %2511 = trunc i64 %2510 to i32
  br label %2512

2512:                                             ; preds = %2507, %2504
  %2513 = phi i32 [ %2511, %2507 ], [ %2431, %2504 ]
  %2514 = shl i32 %2513, 1
  br label %Handler_0x1a30.exit.i88

2515:                                             ; preds = %__block_stub_0.17.exit
  %2516 = and i32 %2486, 15
  %2517 = trunc nuw nsw i32 %2516 to i8
  switch i8 %2517, label %2520 [
    i8 0, label %Handler_0x1a30.exit.i88
    i8 1, label %2518
  ]

2518:                                             ; preds = %2515
  %2519 = lshr i32 %2431, 1
  br label %Handler_0x1a30.exit.i88

2520:                                             ; preds = %2515
  %2521 = add nsw i32 %2516, -1
  %2522 = zext nneg i32 %2521 to i64
  %2523 = lshr i64 %2487, %2522
  %2524 = lshr i64 %2523, 1
  %2525 = trunc nuw nsw i64 %2524 to i32
  br label %Handler_0x1a30.exit.i88

2526:                                             ; preds = %__block_stub_0.17.exit
  unreachable

Handler_0x1a30.exit.i88:                          ; preds = %2520, %2518, %2515, %2512, %2504, %2501, %2499, %2497, %2495, %2493, %2491
  %2527 = phi i32 [ %2519, %2518 ], [ %2492, %2491 ], [ %2494, %2493 ], [ %2496, %2495 ], [ %2498, %2497 ], [ %2500, %2499 ], [ %2503, %2501 ], [ %2431, %2504 ], [ %2514, %2512 ], [ %2431, %2515 ], [ %2525, %2520 ]
  store i32 %2527, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2528 = load i32, ptr %56, align 1
  %2529 = load i32, ptr %58, align 1
  %2530 = icmp ugt i32 %2528, %2529
  br i1 %2530, label %inst_0x1dba.i.i90, label %__block_stub_0.15.exit

inst_0x1dba.i.i90:                                ; preds = %Handler_0x1a30.exit.i88
  tail call void @exit(i32 1) #3
  unreachable

__block_stub_0.15.exit:                           ; preds = %Handler_0x1a30.exit.i88
  %2531 = load i64, ptr %61, align 1
  %2532 = load i32, ptr %63, align 1
  %2533 = trunc i32 %2532 to i16
  %2534 = getelementptr inbounds nuw i8, ptr %4, i64 %2531
  store i16 %2533, ptr %2534, align 1
  store i16 %2336, ptr %415, align 1
  %2535 = load i16, ptr %2483, align 1
  %2536 = zext i16 %2535 to i32
  store i32 %2536, ptr %5, align 1
  %2537 = zext i32 %2527 to i64
  switch i64 %2490, label %2570 [
    i64 0, label %2635
    i64 1, label %2651
    i64 2, label %2667
    i64 3, label %2682
    i64 4, label %2697
    i64 5, label %2712
    i64 6, label %2538
    i64 7, label %2554
  ]

2538:                                             ; preds = %__block_stub_0.15.exit
  %2539 = and i32 %2486, 15
  %2540 = trunc nuw nsw i32 %2539 to i8
  switch i8 %2540, label %2571 [
    i8 0, label %.thread192
    i8 1, label %.thread194
  ]

.thread194:                                       ; preds = %2538
  %2541 = shl i32 %2527, 1
  %2542 = load i64, ptr %61, align 1
  %2543 = load i32, ptr %63, align 1
  %2544 = trunc i32 %2543 to i16
  %2545 = getelementptr inbounds nuw i8, ptr %4, i64 %2542
  store i16 %2544, ptr %2545, align 1
  store i32 %70, ptr %68, align 1
  store i16 7, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99652 to ptr), align 2
  %2546 = load i16, ptr %2483, align 1
  %2547 = zext i16 %2546 to i32
  store i32 %2547, ptr %5, align 1
  br label %2584

.thread192:                                       ; preds = %2538
  %2548 = load i64, ptr %61, align 1
  %2549 = load i32, ptr %63, align 1
  %2550 = trunc i32 %2549 to i16
  %2551 = getelementptr inbounds nuw i8, ptr %4, i64 %2548
  store i16 %2550, ptr %2551, align 1
  store i32 %70, ptr %68, align 1
  store i16 7, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99652 to ptr), align 2
  %2552 = load i16, ptr %2483, align 1
  %2553 = zext i16 %2552 to i32
  store i32 %2553, ptr %5, align 1
  br label %2601

2554:                                             ; preds = %__block_stub_0.15.exit
  %2555 = and i32 %2486, 15
  %2556 = trunc nuw nsw i32 %2555 to i8
  switch i8 %2556, label %2587 [
    i8 0, label %.thread195
    i8 1, label %.thread197
  ]

.thread195:                                       ; preds = %2554
  %2557 = load i64, ptr %61, align 1
  %2558 = load i32, ptr %63, align 1
  %2559 = trunc i32 %2558 to i16
  %2560 = getelementptr inbounds nuw i8, ptr %4, i64 %2557
  store i16 %2559, ptr %2560, align 1
  store i32 %70, ptr %68, align 1
  store i16 7, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99652 to ptr), align 2
  %2561 = load i16, ptr %2483, align 1
  %2562 = zext i16 %2561 to i32
  store i32 %2562, ptr %5, align 1
  br label %2618

.thread197:                                       ; preds = %2554
  %2563 = lshr i32 %2527, 2
  %2564 = load i64, ptr %61, align 1
  %2565 = load i32, ptr %63, align 1
  %2566 = trunc i32 %2565 to i16
  %2567 = getelementptr inbounds nuw i8, ptr %4, i64 %2564
  store i16 %2566, ptr %2567, align 1
  store i32 %70, ptr %68, align 1
  store i16 7, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99652 to ptr), align 2
  %2568 = load i16, ptr %2483, align 1
  %2569 = zext i16 %2568 to i32
  store i32 %2569, ptr %5, align 1
  br label %2618

2570:                                             ; preds = %__block_stub_0.15.exit
  unreachable

2571:                                             ; preds = %2538
  %2572 = add nsw i32 %2539, -1
  %2573 = zext nneg i32 %2572 to i64
  %2574 = shl nuw nsw i64 %2537, %2573
  %2575 = shl nuw i64 %2574, 1
  %2576 = load i64, ptr %61, align 1
  %2577 = load i32, ptr %63, align 1
  %2578 = trunc i32 %2577 to i16
  %2579 = getelementptr inbounds nuw i8, ptr %4, i64 %2576
  store i16 %2578, ptr %2579, align 1
  store i32 %70, ptr %68, align 1
  store i16 7, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99652 to ptr), align 2
  %2580 = load i16, ptr %2483, align 1
  %2581 = zext i16 %2580 to i32
  store i32 %2581, ptr %5, align 1
  %2582 = shl i64 %2575, %2573
  %2583 = trunc i64 %2582 to i32
  br label %2584

2584:                                             ; preds = %2571, %.thread194
  %2585 = phi i32 [ %2583, %2571 ], [ %2541, %.thread194 ]
  %2586 = shl i32 %2585, 1
  br label %2601

2587:                                             ; preds = %2554
  %2588 = add nsw i32 %2555, -1
  %2589 = zext nneg i32 %2588 to i64
  %2590 = lshr i64 %2537, %2589
  %2591 = lshr i64 %2590, 1
  %2592 = load i64, ptr %61, align 1
  %2593 = load i32, ptr %63, align 1
  %2594 = trunc i32 %2593 to i16
  %2595 = getelementptr inbounds nuw i8, ptr %4, i64 %2592
  store i16 %2594, ptr %2595, align 1
  store i32 %70, ptr %68, align 1
  store i16 7, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99652 to ptr), align 2
  %2596 = load i16, ptr %2483, align 1
  %2597 = zext i16 %2596 to i32
  store i32 %2597, ptr %5, align 1
  %2598 = lshr i64 %2591, %2589
  %2599 = lshr i64 %2598, 1
  %2600 = trunc nuw nsw i64 %2599 to i32
  br label %2618

2601:                                             ; preds = %2584, %.thread192
  %2602 = phi i32 [ %2527, %.thread192 ], [ %2586, %2584 ]
  store i32 %2602, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2603 = load i64, ptr %61, align 1
  %2604 = load i32, ptr %63, align 1
  %2605 = trunc i32 %2604 to i16
  %2606 = getelementptr inbounds nuw i8, ptr %4, i64 %2603
  store i16 %2605, ptr %2606, align 1
  store i32 0, ptr %67, align 1
  store i32 %2184, ptr %122, align 1
  store i32 1, ptr %123, align 1
  store i32 %1006, ptr %124, align 1
  %2607 = and i32 %2343, 15
  %2608 = trunc nuw nsw i32 %2607 to i8
  switch i8 %2608, label %2609 [
    i8 0, label %2729
    i8 1, label %2615
  ]

2609:                                             ; preds = %2601
  %2610 = zext i32 %2478 to i64
  %2611 = add nsw i32 %2607, -1
  %2612 = zext nneg i32 %2611 to i64
  %2613 = shl nuw nsw i64 %2610, %2612
  %2614 = trunc i64 %2613 to i32
  br label %2615

2615:                                             ; preds = %2609, %2601
  %2616 = phi i32 [ %2614, %2609 ], [ %2478, %2601 ]
  %2617 = shl i32 %2616, 1
  br label %2729

2618:                                             ; preds = %2587, %.thread197, %.thread195
  %2619 = phi i32 [ %2600, %2587 ], [ %2527, %.thread195 ], [ %2563, %.thread197 ]
  store i32 %2619, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2620 = load i64, ptr %61, align 1
  %2621 = load i32, ptr %63, align 1
  %2622 = trunc i32 %2621 to i16
  %2623 = getelementptr inbounds nuw i8, ptr %4, i64 %2620
  store i16 %2622, ptr %2623, align 1
  store i32 0, ptr %67, align 1
  store i32 %2184, ptr %122, align 1
  store i32 1, ptr %123, align 1
  store i32 %1006, ptr %124, align 1
  %2624 = and i32 %2343, 15
  %2625 = trunc nuw nsw i32 %2624 to i8
  switch i8 %2625, label %2628 [
    i8 0, label %2742
    i8 1, label %2626
  ]

2626:                                             ; preds = %2618
  %2627 = lshr i32 %2478, 1
  br label %2742

2628:                                             ; preds = %2618
  %2629 = zext i32 %2478 to i64
  %2630 = add nsw i32 %2624, -1
  %2631 = zext nneg i32 %2630 to i64
  %2632 = lshr i64 %2629, %2631
  %2633 = lshr i64 %2632, 1
  %2634 = trunc nuw nsw i64 %2633 to i32
  br label %2742

2635:                                             ; preds = %__block_stub_0.15.exit
  %2636 = load i64, ptr %61, align 1
  %2637 = load i32, ptr %63, align 1
  %2638 = trunc i32 %2637 to i16
  %2639 = getelementptr inbounds nuw i8, ptr %4, i64 %2636
  store i16 %2638, ptr %2639, align 1
  %2640 = load i16, ptr %2483, align 1
  %2641 = zext i16 %2640 to i32
  store i32 %2641, ptr %5, align 1
  %2642 = load i64, ptr %61, align 1
  %2643 = load i32, ptr %63, align 1
  %2644 = trunc i32 %2643 to i16
  %2645 = getelementptr inbounds nuw i8, ptr %4, i64 %2642
  store i16 %2644, ptr %2645, align 1
  %2646 = add i32 %2478, %2343
  store i16 %2336, ptr %382, align 1
  %2647 = load i16, ptr %2483, align 1
  %2648 = zext i16 %2647 to i32
  store i32 %2648, ptr %5, align 1
  store i32 4, ptr %6, align 1
  %2649 = mul i32 %2486, 3
  %2650 = add i32 %2527, %2649
  br label %Handler_0x1d90.exit.i99

2651:                                             ; preds = %__block_stub_0.15.exit
  %2652 = load i64, ptr %61, align 1
  %2653 = load i32, ptr %63, align 1
  %2654 = trunc i32 %2653 to i16
  %2655 = getelementptr inbounds nuw i8, ptr %4, i64 %2652
  store i16 %2654, ptr %2655, align 1
  store i32 %70, ptr %68, align 1
  store i16 7, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99652 to ptr), align 2
  %2656 = load i16, ptr %2483, align 1
  %2657 = zext i16 %2656 to i32
  store i32 %2657, ptr %5, align 1
  %2658 = load i64, ptr %61, align 1
  %2659 = load i32, ptr %63, align 1
  %2660 = trunc i32 %2659 to i16
  %2661 = getelementptr inbounds nuw i8, ptr %4, i64 %2658
  store i16 %2660, ptr %2661, align 1
  %2662 = sub i32 %2478, %2343
  store i32 %2662, ptr %129, align 1
  store i8 %2481, ptr %328, align 1
  store i16 %2336, ptr %382, align 1
  %2663 = load i16, ptr %2483, align 1
  %2664 = zext i16 %2663 to i32
  store i32 %2664, ptr %5, align 1
  store i32 4, ptr %6, align 1
  %2665 = mul i32 %2486, -3
  %2666 = add i32 %2527, %2665
  br label %Handler_0x1d90.exit.i99

2667:                                             ; preds = %__block_stub_0.15.exit
  %2668 = and i32 %2527, %2486
  %2669 = load i64, ptr %61, align 1
  %2670 = load i32, ptr %63, align 1
  %2671 = trunc i32 %2670 to i16
  %2672 = getelementptr inbounds nuw i8, ptr %4, i64 %2669
  store i16 %2671, ptr %2672, align 1
  store i32 %70, ptr %68, align 1
  store i16 7, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99652 to ptr), align 2
  %2673 = load i16, ptr %2483, align 1
  %2674 = zext i16 %2673 to i32
  store i32 %2674, ptr %5, align 1
  store i32 %2668, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2675 = load i64, ptr %61, align 1
  %2676 = load i32, ptr %63, align 1
  %2677 = trunc i32 %2676 to i16
  %2678 = getelementptr inbounds nuw i8, ptr %4, i64 %2675
  store i16 %2677, ptr %2678, align 1
  store i32 0, ptr %67, align 1
  %2679 = and i32 %2478, %2343
  store i32 %2679, ptr %129, align 1
  store i8 %2481, ptr %328, align 1
  store i8 %2388, ptr %333, align 1
  store i16 %2336, ptr %382, align 1
  %2680 = load i16, ptr %2483, align 1
  %2681 = zext i16 %2680 to i32
  store i32 %2681, ptr %5, align 1
  store i32 4, ptr %6, align 1
  br label %Handler_0x1d90.exit.i99

2682:                                             ; preds = %__block_stub_0.15.exit
  %2683 = or i32 %2527, %2486
  %2684 = load i64, ptr %61, align 1
  %2685 = load i32, ptr %63, align 1
  %2686 = trunc i32 %2685 to i16
  %2687 = getelementptr inbounds nuw i8, ptr %4, i64 %2684
  store i16 %2686, ptr %2687, align 1
  store i32 %70, ptr %68, align 1
  store i16 7, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99652 to ptr), align 2
  %2688 = load i16, ptr %2483, align 1
  %2689 = zext i16 %2688 to i32
  store i32 %2689, ptr %5, align 1
  store i32 %2683, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2690 = load i64, ptr %61, align 1
  %2691 = load i32, ptr %63, align 1
  %2692 = trunc i32 %2691 to i16
  %2693 = getelementptr inbounds nuw i8, ptr %4, i64 %2690
  store i16 %2692, ptr %2693, align 1
  store i32 0, ptr %67, align 1
  store i32 %2184, ptr %122, align 1
  %2694 = or i32 %2478, %2343
  store i32 %2694, ptr %129, align 1
  store i8 %2481, ptr %328, align 1
  store i8 %2388, ptr %333, align 1
  store i16 %2336, ptr %382, align 1
  %2695 = load i16, ptr %2483, align 1
  %2696 = zext i16 %2695 to i32
  store i32 %2696, ptr %5, align 1
  store i32 4, ptr %6, align 1
  br label %Handler_0x1d90.exit.i99

2697:                                             ; preds = %__block_stub_0.15.exit
  %2698 = xor i32 %2527, %2486
  %2699 = load i64, ptr %61, align 1
  %2700 = load i32, ptr %63, align 1
  %2701 = trunc i32 %2700 to i16
  %2702 = getelementptr inbounds nuw i8, ptr %4, i64 %2699
  store i16 %2701, ptr %2702, align 1
  store i32 %70, ptr %68, align 1
  store i16 7, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99652 to ptr), align 2
  %2703 = load i16, ptr %2483, align 1
  %2704 = zext i16 %2703 to i32
  store i32 %2704, ptr %5, align 1
  store i32 %2527, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2705 = load i64, ptr %61, align 1
  %2706 = load i32, ptr %63, align 1
  %2707 = trunc i32 %2706 to i16
  %2708 = getelementptr inbounds nuw i8, ptr %4, i64 %2705
  store i16 %2707, ptr %2708, align 1
  store i32 0, ptr %67, align 1
  store i32 %2184, ptr %122, align 1
  store i32 1, ptr %123, align 1
  %2709 = xor i32 %2478, %2343
  store i32 %2709, ptr %129, align 1
  store i8 %2481, ptr %328, align 1
  store i8 %2388, ptr %333, align 1
  store i16 %2336, ptr %382, align 1
  %2710 = load i16, ptr %2483, align 1
  %2711 = zext i16 %2710 to i32
  store i32 %2711, ptr %5, align 1
  store i32 4, ptr %6, align 1
  br label %Handler_0x1d90.exit.i99

2712:                                             ; preds = %__block_stub_0.15.exit
  %2713 = and i32 %2527, 65535
  %2714 = xor i32 %2713, 65535
  %2715 = load i64, ptr %61, align 1
  %2716 = load i32, ptr %63, align 1
  %2717 = trunc i32 %2716 to i16
  %2718 = getelementptr inbounds nuw i8, ptr %4, i64 %2715
  store i16 %2717, ptr %2718, align 1
  store i32 %70, ptr %68, align 1
  store i16 7, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99652 to ptr), align 2
  %2719 = load i16, ptr %2483, align 1
  %2720 = zext i16 %2719 to i32
  store i32 %2720, ptr %5, align 1
  store i32 %2713, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2721 = load i64, ptr %61, align 1
  %2722 = load i32, ptr %63, align 1
  %2723 = trunc i32 %2722 to i16
  %2724 = getelementptr inbounds nuw i8, ptr %4, i64 %2721
  store i16 %2723, ptr %2724, align 1
  store i32 0, ptr %67, align 1
  store i32 %2184, ptr %122, align 1
  store i32 1, ptr %123, align 1
  %2725 = and i32 %2478, 65535
  %2726 = xor i32 %2725, 65535
  store i32 %2726, ptr %129, align 1
  store i8 %2481, ptr %328, align 1
  store i8 %2388, ptr %333, align 1
  store i16 %2336, ptr %382, align 1
  %2727 = load i16, ptr %2483, align 1
  %2728 = zext i16 %2727 to i32
  store i32 %2728, ptr %5, align 1
  store i32 4, ptr %6, align 1
  br label %Handler_0x1d90.exit.i99

2729:                                             ; preds = %2615, %2601
  %2730 = phi i32 [ %2478, %2601 ], [ %2617, %2615 ]
  store i32 %2730, ptr %129, align 1
  store i8 %2481, ptr %328, align 1
  store i8 %2388, ptr %333, align 1
  store i16 %2336, ptr %382, align 1
  %2731 = load i16, ptr %2483, align 1
  %2732 = zext i16 %2731 to i32
  store i32 %2732, ptr %5, align 1
  store i32 4, ptr %6, align 1
  switch i8 %2540, label %2733 [
    i8 0, label %Handler_0x1d90.exit.i99
    i8 1, label %2739
  ]

2733:                                             ; preds = %2729
  %2734 = zext i32 %2602 to i64
  %2735 = add nsw i32 %2539, -1
  %2736 = zext nneg i32 %2735 to i64
  %2737 = shl nuw nsw i64 %2734, %2736
  %2738 = trunc i64 %2737 to i32
  br label %2739

2739:                                             ; preds = %2733, %2729
  %2740 = phi i32 [ %2738, %2733 ], [ %2602, %2729 ]
  %2741 = shl i32 %2740, 1
  br label %Handler_0x1d90.exit.i99

2742:                                             ; preds = %2628, %2626, %2618
  %2743 = phi i32 [ %2634, %2628 ], [ %2478, %2618 ], [ %2627, %2626 ]
  store i32 %2743, ptr %129, align 1
  store i8 %2481, ptr %328, align 1
  store i8 %2388, ptr %333, align 1
  store i16 %2336, ptr %382, align 1
  %2744 = load i16, ptr %2483, align 1
  %2745 = zext i16 %2744 to i32
  store i32 %2745, ptr %5, align 1
  store i32 4, ptr %6, align 1
  switch i8 %2556, label %2748 [
    i8 0, label %Handler_0x1d90.exit.i99
    i8 1, label %2746
  ]

2746:                                             ; preds = %2742
  %2747 = lshr i32 %2619, 1
  br label %Handler_0x1d90.exit.i99

2748:                                             ; preds = %2742
  %2749 = zext i32 %2619 to i64
  %2750 = add nsw i32 %2555, -1
  %2751 = zext nneg i32 %2750 to i64
  %2752 = lshr i64 %2749, %2751
  %2753 = lshr i64 %2752, 1
  %2754 = trunc nuw nsw i64 %2753 to i32
  br label %Handler_0x1d90.exit.i99

Handler_0x1d90.exit.i99:                          ; preds = %2748, %2746, %2742, %2739, %2729, %2712, %2697, %2682, %2667, %2651, %2635
  %2755 = phi i32 [ %2743, %2746 ], [ %2646, %2635 ], [ %2662, %2651 ], [ %2679, %2667 ], [ %2694, %2682 ], [ %2709, %2697 ], [ %2726, %2712 ], [ %2730, %2729 ], [ %2730, %2739 ], [ %2743, %2742 ], [ %2743, %2748 ]
  %2756 = phi i32 [ %2747, %2746 ], [ %2650, %2635 ], [ %2666, %2651 ], [ %2668, %2667 ], [ %2683, %2682 ], [ %2698, %2697 ], [ %2714, %2712 ], [ %2602, %2729 ], [ %2741, %2739 ], [ %2619, %2742 ], [ %2754, %2748 ]
  store i32 %2756, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2757 = load i64, ptr %61, align 1
  %2758 = load i32, ptr %63, align 1
  %2759 = trunc i32 %2758 to i16
  %2760 = getelementptr inbounds nuw i8, ptr %4, i64 %2757
  store i16 %2759, ptr %2760, align 1
  store i32 0, ptr %67, align 1
  store i32 %2184, ptr %122, align 1
  store i32 217, ptr %123, align 1
  store i32 %1006, ptr %124, align 1
  %2761 = zext i32 %2755 to i64
  %2762 = load i64, ptr %387, align 1
  %2763 = add i64 %2762, -6368
  %2764 = tail call i64 @llvm.fshl.i64(i64 %2763, i64 %2763, i64 60)
  switch i64 %2764, label %2800 [
    i64 0, label %2765
    i64 1, label %2767
    i64 2, label %2769
    i64 3, label %2771
    i64 4, label %2773
    i64 5, label %2775
    i64 6, label %2778
    i64 7, label %2789
  ]

2765:                                             ; preds = %Handler_0x1d90.exit.i99
  %2766 = add i32 %2755, %2343
  br label %__block_stub_0.9.exit

2767:                                             ; preds = %Handler_0x1d90.exit.i99
  %2768 = sub i32 %2755, %2343
  br label %__block_stub_0.9.exit

2769:                                             ; preds = %Handler_0x1d90.exit.i99
  %2770 = and i32 %2755, %2343
  br label %__block_stub_0.9.exit

2771:                                             ; preds = %Handler_0x1d90.exit.i99
  %2772 = or i32 %2755, %2343
  br label %__block_stub_0.9.exit

2773:                                             ; preds = %Handler_0x1d90.exit.i99
  %2774 = xor i32 %2755, %2343
  br label %__block_stub_0.9.exit

2775:                                             ; preds = %Handler_0x1d90.exit.i99
  %2776 = and i32 %2755, 65535
  %2777 = xor i32 %2776, 65535
  br label %__block_stub_0.9.exit

2778:                                             ; preds = %Handler_0x1d90.exit.i99
  %2779 = and i32 %2343, 15
  %2780 = trunc nuw nsw i32 %2779 to i8
  switch i8 %2780, label %2781 [
    i8 0, label %__block_stub_0.9.exit
    i8 1, label %2786
  ]

2781:                                             ; preds = %2778
  %2782 = add nsw i32 %2779, -1
  %2783 = zext nneg i32 %2782 to i64
  %2784 = shl nuw nsw i64 %2761, %2783
  %2785 = trunc i64 %2784 to i32
  br label %2786

2786:                                             ; preds = %2781, %2778
  %2787 = phi i32 [ %2785, %2781 ], [ %2755, %2778 ]
  %2788 = shl i32 %2787, 1
  br label %__block_stub_0.9.exit

2789:                                             ; preds = %Handler_0x1d90.exit.i99
  %2790 = and i32 %2343, 15
  %2791 = trunc nuw nsw i32 %2790 to i8
  switch i8 %2791, label %2794 [
    i8 0, label %__block_stub_0.9.exit
    i8 1, label %2792
  ]

2792:                                             ; preds = %2789
  %2793 = lshr i32 %2755, 1
  br label %__block_stub_0.9.exit

2794:                                             ; preds = %2789
  %2795 = add nsw i32 %2790, -1
  %2796 = zext nneg i32 %2795 to i64
  %2797 = lshr i64 %2761, %2796
  %2798 = lshr i64 %2797, 1
  %2799 = trunc nuw nsw i64 %2798 to i32
  br label %__block_stub_0.9.exit

2800:                                             ; preds = %Handler_0x1d90.exit.i99
  unreachable

__block_stub_0.9.exit:                            ; preds = %2794, %2792, %2789, %2786, %2778, %2775, %2773, %2771, %2769, %2767, %2765
  %2801 = phi i32 [ %2793, %2792 ], [ %2766, %2765 ], [ %2768, %2767 ], [ %2770, %2769 ], [ %2772, %2771 ], [ %2774, %2773 ], [ %2777, %2775 ], [ %2755, %2778 ], [ %2788, %2786 ], [ %2755, %2789 ], [ %2799, %2794 ]
  store i32 %2801, ptr %129, align 1
  store i8 %2481, ptr %328, align 1
  store i8 %2388, ptr %333, align 1
  store i8 %2391, ptr %403, align 1
  store i32 %70, ptr %68, align 1
  store i16 7, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 226, ptr inttoptr (i64 99656 to ptr), align 2
  store i16 3, ptr inttoptr (i64 99660 to ptr), align 2
  store i16 39, ptr inttoptr (i64 99664 to ptr), align 2
  %2802 = load i16, ptr %2483, align 1
  %2803 = zext i16 %2802 to i32
  store i32 %2803, ptr %5, align 1
  %2804 = zext i32 %2756 to i64
  switch i64 %2490, label %2840 [
    i64 0, label %2805
    i64 1, label %2807
    i64 2, label %2809
    i64 3, label %2811
    i64 4, label %2813
    i64 5, label %2815
    i64 6, label %2818
    i64 7, label %2829
  ]

2805:                                             ; preds = %__block_stub_0.9.exit
  %2806 = add i32 %2756, %2486
  br label %Handler_0x1d90.exit.i103

2807:                                             ; preds = %__block_stub_0.9.exit
  %2808 = sub i32 %2756, %2486
  br label %Handler_0x1d90.exit.i103

2809:                                             ; preds = %__block_stub_0.9.exit
  %2810 = and i32 %2756, %2486
  br label %Handler_0x1d90.exit.i103

2811:                                             ; preds = %__block_stub_0.9.exit
  %2812 = or i32 %2756, %2486
  br label %Handler_0x1d90.exit.i103

2813:                                             ; preds = %__block_stub_0.9.exit
  %2814 = xor i32 %2756, %2486
  br label %Handler_0x1d90.exit.i103

2815:                                             ; preds = %__block_stub_0.9.exit
  %2816 = and i32 %2756, 65535
  %2817 = xor i32 %2816, 65535
  br label %Handler_0x1d90.exit.i103

2818:                                             ; preds = %__block_stub_0.9.exit
  %2819 = and i32 %2486, 15
  %2820 = trunc nuw nsw i32 %2819 to i8
  switch i8 %2820, label %2821 [
    i8 0, label %Handler_0x1d90.exit.i103
    i8 1, label %2826
  ]

2821:                                             ; preds = %2818
  %2822 = add nsw i32 %2819, -1
  %2823 = zext nneg i32 %2822 to i64
  %2824 = shl nuw nsw i64 %2804, %2823
  %2825 = trunc i64 %2824 to i32
  br label %2826

2826:                                             ; preds = %2821, %2818
  %2827 = phi i32 [ %2825, %2821 ], [ %2756, %2818 ]
  %2828 = shl i32 %2827, 1
  br label %Handler_0x1d90.exit.i103

2829:                                             ; preds = %__block_stub_0.9.exit
  %2830 = and i32 %2486, 15
  %2831 = trunc nuw nsw i32 %2830 to i8
  switch i8 %2831, label %2834 [
    i8 0, label %Handler_0x1d90.exit.i103
    i8 1, label %2832
  ]

2832:                                             ; preds = %2829
  %2833 = lshr i32 %2756, 1
  br label %Handler_0x1d90.exit.i103

2834:                                             ; preds = %2829
  %2835 = add nsw i32 %2830, -1
  %2836 = zext nneg i32 %2835 to i64
  %2837 = lshr i64 %2804, %2836
  %2838 = lshr i64 %2837, 1
  %2839 = trunc nuw nsw i64 %2838 to i32
  br label %Handler_0x1d90.exit.i103

2840:                                             ; preds = %__block_stub_0.9.exit
  unreachable

Handler_0x1d90.exit.i103:                         ; preds = %2834, %2832, %2829, %2826, %2818, %2815, %2813, %2811, %2809, %2807, %2805
  %2841 = phi i32 [ %2833, %2832 ], [ %2806, %2805 ], [ %2808, %2807 ], [ %2810, %2809 ], [ %2812, %2811 ], [ %2814, %2813 ], [ %2817, %2815 ], [ %2756, %2818 ], [ %2828, %2826 ], [ %2756, %2829 ], [ %2839, %2834 ]
  %2842 = load i64, ptr %61, align 1
  %2843 = load i32, ptr %63, align 1
  %2844 = trunc i32 %2843 to i16
  %2845 = getelementptr inbounds nuw i8, ptr %4, i64 %2842
  store i16 %2844, ptr %2845, align 1
  %2846 = load i64, ptr %416, align 1
  %2847 = add i64 %2846, -6496
  %2848 = tail call i64 @llvm.fshl.i64(i64 %2847, i64 %2847, i64 60)
  switch i64 %2848, label %2870 [
    i64 0, label %2849
    i64 1, label %2852
    i64 2, label %2856
    i64 3, label %2859
    i64 4, label %2863
    i64 5, label %2866
  ]

2849:                                             ; preds = %Handler_0x1d90.exit.i103
  %2850 = load i8, ptr %419, align 1
  %2851 = zext i8 %2850 to i32
  br label %Handler_0x1a90.exit.i

2852:                                             ; preds = %Handler_0x1d90.exit.i103
  %2853 = load i8, ptr %419, align 1
  %2854 = icmp eq i8 %2853, 0
  %2855 = zext i1 %2854 to i32
  br label %Handler_0x1a90.exit.i

2856:                                             ; preds = %Handler_0x1d90.exit.i103
  %2857 = load i8, ptr %418, align 1
  %2858 = zext i8 %2857 to i32
  br label %Handler_0x1a90.exit.i

2859:                                             ; preds = %Handler_0x1d90.exit.i103
  %2860 = load i8, ptr %418, align 1
  %2861 = icmp eq i8 %2860, 0
  %2862 = zext i1 %2861 to i32
  br label %Handler_0x1a90.exit.i

2863:                                             ; preds = %Handler_0x1d90.exit.i103
  %2864 = load i8, ptr %417, align 1
  %2865 = zext i8 %2864 to i32
  br label %Handler_0x1a90.exit.i

2866:                                             ; preds = %Handler_0x1d90.exit.i103
  %2867 = load i8, ptr %417, align 1
  %2868 = icmp eq i8 %2867, 0
  %2869 = zext i1 %2868 to i32
  br label %Handler_0x1a90.exit.i

2870:                                             ; preds = %Handler_0x1d90.exit.i103
  unreachable

Handler_0x1a90.exit.i:                            ; preds = %2866, %2863, %2859, %2856, %2852, %2849
  %2871 = phi i32 [ %2869, %2866 ], [ %2851, %2849 ], [ %2855, %2852 ], [ %2858, %2856 ], [ %2862, %2859 ], [ %2865, %2863 ]
  store i32 %2871, ptr %420, align 1
  %2872 = load i32, ptr %421, align 1
  %2873 = icmp eq i32 %2872, 0
  br i1 %2873, label %inst_0x1de81.i.i, label %Handler_0x1dc0.exit.i

inst_0x1de81.i.i:                                 ; preds = %Handler_0x1a90.exit.i
  %2874 = load i32, ptr %422, align 1
  %2875 = add i32 %2874, 6
  store i32 %2875, ptr %422, align 1
  br label %Handler_0x1dc0.exit.i

Handler_0x1dc0.exit.i:                            ; preds = %inst_0x1de81.i.i, %Handler_0x1a90.exit.i
  %2876 = load i16, ptr %2483, align 1
  %2877 = zext i16 %2876 to i32
  store i32 %2877, ptr %5, align 1
  store i32 226, ptr %6, align 1
  %2878 = zext i32 %2841 to i64
  switch i64 %2490, label %2914 [
    i64 0, label %2879
    i64 1, label %2881
    i64 2, label %2883
    i64 3, label %2885
    i64 4, label %2887
    i64 5, label %2889
    i64 6, label %2892
    i64 7, label %2903
  ]

2879:                                             ; preds = %Handler_0x1dc0.exit.i
  %2880 = add i32 %2841, %2486
  br label %Handler_0x1a30.exit1.i104

2881:                                             ; preds = %Handler_0x1dc0.exit.i
  %2882 = sub i32 %2841, %2486
  br label %Handler_0x1a30.exit1.i104

2883:                                             ; preds = %Handler_0x1dc0.exit.i
  %2884 = and i32 %2841, %2486
  br label %Handler_0x1a30.exit1.i104

2885:                                             ; preds = %Handler_0x1dc0.exit.i
  %2886 = or i32 %2841, %2486
  br label %Handler_0x1a30.exit1.i104

2887:                                             ; preds = %Handler_0x1dc0.exit.i
  %2888 = xor i32 %2841, %2486
  br label %Handler_0x1a30.exit1.i104

2889:                                             ; preds = %Handler_0x1dc0.exit.i
  %2890 = and i32 %2841, 65535
  %2891 = xor i32 %2890, 65535
  br label %Handler_0x1a30.exit1.i104

2892:                                             ; preds = %Handler_0x1dc0.exit.i
  %2893 = and i32 %2486, 15
  %2894 = trunc nuw nsw i32 %2893 to i8
  switch i8 %2894, label %2895 [
    i8 0, label %Handler_0x1a30.exit1.i104
    i8 1, label %2900
  ]

2895:                                             ; preds = %2892
  %2896 = add nsw i32 %2893, -1
  %2897 = zext nneg i32 %2896 to i64
  %2898 = shl nuw nsw i64 %2878, %2897
  %2899 = trunc i64 %2898 to i32
  br label %2900

2900:                                             ; preds = %2895, %2892
  %2901 = phi i32 [ %2899, %2895 ], [ %2841, %2892 ]
  %2902 = shl i32 %2901, 1
  br label %Handler_0x1a30.exit1.i104

2903:                                             ; preds = %Handler_0x1dc0.exit.i
  %2904 = and i32 %2486, 15
  %2905 = trunc nuw nsw i32 %2904 to i8
  switch i8 %2905, label %2908 [
    i8 0, label %Handler_0x1a30.exit1.i104
    i8 1, label %2906
  ]

2906:                                             ; preds = %2903
  %2907 = lshr i32 %2841, 1
  br label %Handler_0x1a30.exit1.i104

2908:                                             ; preds = %2903
  %2909 = add nsw i32 %2904, -1
  %2910 = zext nneg i32 %2909 to i64
  %2911 = lshr i64 %2878, %2910
  %2912 = lshr i64 %2911, 1
  %2913 = trunc nuw nsw i64 %2912 to i32
  br label %Handler_0x1a30.exit1.i104

2914:                                             ; preds = %Handler_0x1dc0.exit.i
  unreachable

Handler_0x1a30.exit1.i104:                        ; preds = %2908, %2906, %2903, %2900, %2892, %2889, %2887, %2885, %2883, %2881, %2879
  %2915 = phi i32 [ %2907, %2906 ], [ %2880, %2879 ], [ %2882, %2881 ], [ %2884, %2883 ], [ %2886, %2885 ], [ %2888, %2887 ], [ %2891, %2889 ], [ %2841, %2892 ], [ %2902, %2900 ], [ %2841, %2903 ], [ %2913, %2908 ]
  store i32 %2915, ptr %9, align 1
  store i32 %55, ptr %53, align 1
  %2916 = icmp ult i32 %2528, %2529
  br i1 %2916, label %__block_stub_0.4.exit, label %inst_0x1dba.i2.i105

inst_0x1dba.i2.i105:                              ; preds = %Handler_0x1a30.exit1.i104
  tail call void @exit(i32 1) #3
  unreachable

__block_stub_0.4.exit:                            ; preds = %Handler_0x1a30.exit1.i104
  %2917 = load i64, ptr %61, align 1
  %2918 = load i32, ptr %63, align 1
  %2919 = trunc i32 %2918 to i16
  %2920 = getelementptr inbounds nuw i8, ptr %4, i64 %2917
  store i16 %2919, ptr %2920, align 1
  br label %block_0xc.i
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fshl.i64(i64, i64, i64) #1

; Function Attrs: nofree noreturn
declare void @exit(i32 noundef) #2

attributes #0 = { alwaysinline mustprogress sspstrong uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { cold nounwind }
