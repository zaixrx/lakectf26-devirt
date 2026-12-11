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
  tail call void @exit(i32 1) #5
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
  tail call void @exit(i32 1) #5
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
  %416 = getelementptr inbounds nuw i8, ptr %4, i64 31992
  %417 = getelementptr inbounds nuw i8, ptr %4, i64 49792
  %418 = getelementptr inbounds nuw i8, ptr %4, i64 51906
  %419 = getelementptr inbounds nuw i8, ptr %4, i64 48812
  %420 = getelementptr inbounds nuw i8, ptr %4, i64 48814
  %421 = getelementptr inbounds nuw i8, ptr %4, i64 45721
  %422 = getelementptr inbounds nuw i8, ptr %4, i64 45723
  %423 = getelementptr inbounds nuw i8, ptr %4, i64 42508
  %424 = getelementptr inbounds nuw i8, ptr %4, i64 45717
  %425 = getelementptr inbounds nuw i8, ptr %4, i64 51908
  %426 = getelementptr inbounds nuw i8, ptr %4, i64 32896
  %427 = getelementptr inbounds nuw i8, ptr %4, i64 48708
  %428 = getelementptr inbounds nuw i8, ptr %4, i64 51904
  %429 = getelementptr inbounds nuw i8, ptr %4, i64 29984
  %430 = getelementptr inbounds nuw i8, ptr %4, i64 32870
  %431 = getelementptr inbounds nuw i8, ptr %4, i64 32040
  %432 = getelementptr inbounds nuw i8, ptr %4, i64 51936
  %433 = getelementptr inbounds nuw i8, ptr %4, i64 51937
  %434 = getelementptr inbounds nuw i8, ptr %4, i64 51938
  %435 = getelementptr inbounds nuw i8, ptr %4, i64 49812
  %436 = getelementptr inbounds nuw i8, ptr %4, i64 49812
  %437 = getelementptr inbounds nuw i8, ptr %4, i64 49312
  br label %block_0xc.i

block_0xc.i:                                      ; preds = %__block_stub_0.4.exit, %__block_stub_0.1.exit
  %438 = phi i32 [ %2779, %__block_stub_0.4.exit ], [ %70, %__block_stub_0.1.exit ]
  %439 = phi i32 [ %2873, %__block_stub_0.4.exit ], [ %168, %__block_stub_0.1.exit ]
  %440 = phi i32 [ %2728, %__block_stub_0.4.exit ], [ %59, %__block_stub_0.1.exit ]
  %441 = phi i32 [ %2727, %__block_stub_0.4.exit ], [ %57, %__block_stub_0.1.exit ]
  %442 = phi i32 [ %2726, %__block_stub_0.4.exit ], [ %55, %__block_stub_0.1.exit ]
  %443 = phi i64 [ %2685, %__block_stub_0.4.exit ], [ %13, %__block_stub_0.1.exit ]
  %444 = phi i32 [ %2990, %__block_stub_0.4.exit ], [ %377, %__block_stub_0.1.exit ]
  %445 = phi i32 [ %2682, %__block_stub_0.4.exit ], [ %8, %__block_stub_0.1.exit ]
  %446 = phi i64 [ %2678, %__block_stub_0.4.exit ], [ %1, %__block_stub_0.1.exit ]
  store i16 7, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 14, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 66, ptr inttoptr (i64 99656 to ptr), align 2
  store i16 3, ptr inttoptr (i64 99660 to ptr), align 2
  store i16 12, ptr inttoptr (i64 99664 to ptr), align 2
  %447 = getelementptr inbounds nuw i8, ptr %4, i64 %446
  %448 = load i16, ptr %447, align 1
  %449 = zext i16 %448 to i32
  store i32 %449, ptr %5, align 1
  store i32 3, ptr %6, align 1
  %450 = zext i32 %444 to i64
  %451 = add i64 %443, -6368
  %452 = tail call i64 @llvm.fshl.i64(i64 %451, i64 %451, i64 60)
  switch i64 %452, label %488 [
    i64 0, label %453
    i64 1, label %455
    i64 2, label %457
    i64 3, label %459
    i64 4, label %461
    i64 5, label %463
    i64 6, label %466
    i64 7, label %477
  ]

453:                                              ; preds = %block_0xc.i
  %454 = add i32 %445, %444
  br label %Handler_0x1a30.exit.i6

455:                                              ; preds = %block_0xc.i
  %456 = sub i32 %444, %445
  br label %Handler_0x1a30.exit.i6

457:                                              ; preds = %block_0xc.i
  %458 = and i32 %445, %444
  br label %Handler_0x1a30.exit.i6

459:                                              ; preds = %block_0xc.i
  %460 = or i32 %445, %444
  br label %Handler_0x1a30.exit.i6

461:                                              ; preds = %block_0xc.i
  %462 = xor i32 %445, %444
  br label %Handler_0x1a30.exit.i6

463:                                              ; preds = %block_0xc.i
  %464 = and i32 %444, 65535
  %465 = xor i32 %464, 65535
  br label %Handler_0x1a30.exit.i6

466:                                              ; preds = %block_0xc.i
  %467 = and i32 %445, 15
  %468 = trunc nuw nsw i32 %467 to i8
  switch i8 %468, label %469 [
    i8 0, label %Handler_0x1a30.exit.i6
    i8 1, label %474
  ]

469:                                              ; preds = %466
  %470 = add nsw i32 %467, -1
  %471 = zext nneg i32 %470 to i64
  %472 = shl nuw nsw i64 %450, %471
  %473 = trunc i64 %472 to i32
  br label %474

474:                                              ; preds = %469, %466
  %475 = phi i32 [ %473, %469 ], [ %444, %466 ]
  %476 = shl i32 %475, 1
  br label %Handler_0x1a30.exit.i6

477:                                              ; preds = %block_0xc.i
  %478 = and i32 %445, 15
  %479 = trunc nuw nsw i32 %478 to i8
  switch i8 %479, label %482 [
    i8 0, label %Handler_0x1a30.exit.i6
    i8 1, label %480
  ]

480:                                              ; preds = %477
  %481 = lshr i32 %444, 1
  br label %Handler_0x1a30.exit.i6

482:                                              ; preds = %477
  %483 = add nsw i32 %478, -1
  %484 = zext nneg i32 %483 to i64
  %485 = lshr i64 %450, %484
  %486 = lshr i64 %485, 1
  %487 = trunc nuw nsw i64 %486 to i32
  br label %Handler_0x1a30.exit.i6

488:                                              ; preds = %block_0xc.i
  unreachable

Handler_0x1a30.exit.i6:                           ; preds = %482, %480, %477, %474, %466, %463, %461, %459, %457, %455, %453
  %489 = phi i32 [ %481, %480 ], [ %454, %453 ], [ %456, %455 ], [ %458, %457 ], [ %460, %459 ], [ %462, %461 ], [ %465, %463 ], [ %444, %466 ], [ %476, %474 ], [ %444, %477 ], [ %487, %482 ]
  store i32 %489, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %490 = icmp ugt i32 %441, %440
  br i1 %490, label %inst_0x1dba.i.i13, label %Handler_0x1d90.exit.i7

inst_0x1dba.i.i13:                                ; preds = %Handler_0x1a30.exit.i6
  tail call void @exit(i32 1) #5
  unreachable

Handler_0x1d90.exit.i7:                           ; preds = %Handler_0x1a30.exit.i6
  %491 = load i64, ptr %61, align 1
  %492 = load i32, ptr %63, align 1
  %493 = trunc i32 %492 to i16
  %494 = getelementptr inbounds nuw i8, ptr %4, i64 %491
  store i16 %493, ptr %494, align 1
  %495 = load i16, ptr %447, align 1
  %496 = zext i16 %495 to i32
  store i32 %496, ptr %383, align 1
  %497 = load i64, ptr %384, align 1
  %498 = getelementptr inbounds nuw i8, ptr %4, i64 %497
  %499 = load i16, ptr %498, align 1
  %500 = zext i16 %499 to i32
  store i32 %500, ptr %385, align 1
  store i32 2, ptr %187, align 1
  %501 = load i32, ptr %188, align 1
  %502 = load i32, ptr %386, align 1
  %503 = zext i32 %502 to i64
  %504 = load i64, ptr %387, align 1
  %505 = add i64 %504, -6368
  %506 = tail call i64 @llvm.fshl.i64(i64 %505, i64 %505, i64 60)
  switch i64 %506, label %542 [
    i64 0, label %507
    i64 1, label %509
    i64 2, label %511
    i64 3, label %513
    i64 4, label %515
    i64 5, label %517
    i64 6, label %520
    i64 7, label %531
  ]

507:                                              ; preds = %Handler_0x1d90.exit.i7
  %508 = add i32 %502, %501
  br label %Handler_0x1a30.exit1.i8

509:                                              ; preds = %Handler_0x1d90.exit.i7
  %510 = sub i32 %502, %501
  br label %Handler_0x1a30.exit1.i8

511:                                              ; preds = %Handler_0x1d90.exit.i7
  %512 = and i32 %502, %501
  br label %Handler_0x1a30.exit1.i8

513:                                              ; preds = %Handler_0x1d90.exit.i7
  %514 = or i32 %502, %501
  br label %Handler_0x1a30.exit1.i8

515:                                              ; preds = %Handler_0x1d90.exit.i7
  %516 = xor i32 %502, %501
  br label %Handler_0x1a30.exit1.i8

517:                                              ; preds = %Handler_0x1d90.exit.i7
  %518 = and i32 %502, 65535
  %519 = xor i32 %518, 65535
  br label %Handler_0x1a30.exit1.i8

520:                                              ; preds = %Handler_0x1d90.exit.i7
  %521 = and i32 %501, 15
  %522 = trunc nuw nsw i32 %521 to i8
  switch i8 %522, label %523 [
    i8 0, label %Handler_0x1a30.exit1.i8
    i8 1, label %528
  ]

523:                                              ; preds = %520
  %524 = add nsw i32 %521, -1
  %525 = zext nneg i32 %524 to i64
  %526 = shl nuw nsw i64 %503, %525
  %527 = trunc i64 %526 to i32
  br label %528

528:                                              ; preds = %523, %520
  %529 = phi i32 [ %527, %523 ], [ %502, %520 ]
  %530 = shl i32 %529, 1
  br label %Handler_0x1a30.exit1.i8

531:                                              ; preds = %Handler_0x1d90.exit.i7
  %532 = and i32 %501, 15
  %533 = trunc nuw nsw i32 %532 to i8
  switch i8 %533, label %536 [
    i8 0, label %Handler_0x1a30.exit1.i8
    i8 1, label %534
  ]

534:                                              ; preds = %531
  %535 = lshr i32 %502, 1
  br label %Handler_0x1a30.exit1.i8

536:                                              ; preds = %531
  %537 = add nsw i32 %532, -1
  %538 = zext nneg i32 %537 to i64
  %539 = lshr i64 %503, %538
  %540 = lshr i64 %539, 1
  %541 = trunc nuw nsw i64 %540 to i32
  br label %Handler_0x1a30.exit1.i8

542:                                              ; preds = %Handler_0x1d90.exit.i7
  unreachable

Handler_0x1a30.exit1.i8:                          ; preds = %536, %534, %531, %528, %520, %517, %515, %513, %511, %509, %507
  %543 = phi i32 [ %535, %534 ], [ %508, %507 ], [ %510, %509 ], [ %512, %511 ], [ %514, %513 ], [ %516, %515 ], [ %519, %517 ], [ %502, %520 ], [ %530, %528 ], [ %502, %531 ], [ %541, %536 ]
  store i32 %543, ptr %386, align 1
  %544 = load i32, ptr %388, align 1
  %545 = and i32 %544, 255
  store i32 %545, ptr %388, align 1
  %546 = load i32, ptr %389, align 1
  %547 = zext i32 %546 to i64
  %548 = add nuw nsw i64 %547, 2
  %549 = load i32, ptr %390, align 1
  %550 = zext i32 %549 to i64
  %551 = icmp samesign ugt i64 %548, %550
  br i1 %551, label %inst_0x1dba.i2.i12, label %Handler_0x1d90.exit3.i9

inst_0x1dba.i2.i12:                               ; preds = %Handler_0x1a30.exit1.i8
  tail call void @exit(i32 1) #5
  unreachable

Handler_0x1d90.exit3.i9:                          ; preds = %Handler_0x1a30.exit1.i8
  %552 = load i64, ptr %391, align 1
  %553 = load i32, ptr %392, align 1
  %554 = zext i32 %553 to i64
  %555 = load i32, ptr %393, align 1
  %556 = trunc i32 %555 to i8
  %557 = getelementptr i8, ptr %4, i64 %552
  %558 = getelementptr i8, ptr %557, i64 %554
  store i8 %556, ptr %558, align 1
  %559 = zext i32 %543 to i64
  switch i64 %452, label %595 [
    i64 0, label %560
    i64 1, label %562
    i64 2, label %564
    i64 3, label %566
    i64 4, label %568
    i64 5, label %570
    i64 6, label %573
    i64 7, label %584
  ]

560:                                              ; preds = %Handler_0x1d90.exit3.i9
  %561 = add i32 %543, %501
  br label %Handler_0x1a30.exit4.i10

562:                                              ; preds = %Handler_0x1d90.exit3.i9
  %563 = sub i32 %543, %501
  br label %Handler_0x1a30.exit4.i10

564:                                              ; preds = %Handler_0x1d90.exit3.i9
  %565 = and i32 %543, %501
  br label %Handler_0x1a30.exit4.i10

566:                                              ; preds = %Handler_0x1d90.exit3.i9
  %567 = or i32 %543, %501
  br label %Handler_0x1a30.exit4.i10

568:                                              ; preds = %Handler_0x1d90.exit3.i9
  %569 = xor i32 %543, %501
  br label %Handler_0x1a30.exit4.i10

570:                                              ; preds = %Handler_0x1d90.exit3.i9
  %571 = and i32 %543, 65535
  %572 = xor i32 %571, 65535
  br label %Handler_0x1a30.exit4.i10

573:                                              ; preds = %Handler_0x1d90.exit3.i9
  %574 = and i32 %501, 15
  %575 = trunc nuw nsw i32 %574 to i8
  switch i8 %575, label %576 [
    i8 0, label %Handler_0x1a30.exit4.i10
    i8 1, label %581
  ]

576:                                              ; preds = %573
  %577 = add nsw i32 %574, -1
  %578 = zext nneg i32 %577 to i64
  %579 = shl nuw nsw i64 %559, %578
  %580 = trunc i64 %579 to i32
  br label %581

581:                                              ; preds = %576, %573
  %582 = phi i32 [ %580, %576 ], [ %543, %573 ]
  %583 = shl i32 %582, 1
  br label %Handler_0x1a30.exit4.i10

584:                                              ; preds = %Handler_0x1d90.exit3.i9
  %585 = and i32 %501, 15
  %586 = trunc nuw nsw i32 %585 to i8
  switch i8 %586, label %589 [
    i8 0, label %Handler_0x1a30.exit4.i10
    i8 1, label %587
  ]

587:                                              ; preds = %584
  %588 = lshr i32 %543, 1
  br label %Handler_0x1a30.exit4.i10

589:                                              ; preds = %584
  %590 = add nsw i32 %585, -1
  %591 = zext nneg i32 %590 to i64
  %592 = lshr i64 %559, %591
  %593 = lshr i64 %592, 1
  %594 = trunc nuw nsw i64 %593 to i32
  br label %Handler_0x1a30.exit4.i10

595:                                              ; preds = %Handler_0x1d90.exit3.i9
  unreachable

Handler_0x1a30.exit4.i10:                         ; preds = %589, %587, %584, %581, %573, %570, %568, %566, %564, %562, %560
  %596 = phi i32 [ %588, %587 ], [ %561, %560 ], [ %563, %562 ], [ %565, %564 ], [ %567, %566 ], [ %569, %568 ], [ %572, %570 ], [ %543, %573 ], [ %583, %581 ], [ %543, %584 ], [ %594, %589 ]
  store i32 %596, ptr %228, align 1
  store i32 8, ptr %187, align 1
  %597 = zext i32 %439 to i64
  %598 = load i64, ptr %394, align 1
  %599 = add i64 %598, -6368
  %600 = tail call i64 @llvm.fshl.i64(i64 %599, i64 %599, i64 60)
  switch i64 %600, label %636 [
    i64 0, label %601
    i64 1, label %603
    i64 2, label %605
    i64 3, label %607
    i64 4, label %609
    i64 5, label %611
    i64 6, label %614
    i64 7, label %625
  ]

601:                                              ; preds = %Handler_0x1a30.exit4.i10
  %602 = add i32 %501, %439
  br label %Handler_0x1a30.exit5.i11

603:                                              ; preds = %Handler_0x1a30.exit4.i10
  %604 = sub i32 %439, %501
  br label %Handler_0x1a30.exit5.i11

605:                                              ; preds = %Handler_0x1a30.exit4.i10
  %606 = and i32 %501, %439
  br label %Handler_0x1a30.exit5.i11

607:                                              ; preds = %Handler_0x1a30.exit4.i10
  %608 = or i32 %501, %439
  br label %Handler_0x1a30.exit5.i11

609:                                              ; preds = %Handler_0x1a30.exit4.i10
  %610 = xor i32 %501, %439
  br label %Handler_0x1a30.exit5.i11

611:                                              ; preds = %Handler_0x1a30.exit4.i10
  %612 = and i32 %439, 65535
  %613 = xor i32 %612, 65535
  br label %Handler_0x1a30.exit5.i11

614:                                              ; preds = %Handler_0x1a30.exit4.i10
  %615 = and i32 %501, 15
  %616 = trunc nuw nsw i32 %615 to i8
  switch i8 %616, label %617 [
    i8 0, label %Handler_0x1a30.exit5.i11
    i8 1, label %622
  ]

617:                                              ; preds = %614
  %618 = add nsw i32 %615, -1
  %619 = zext nneg i32 %618 to i64
  %620 = shl nuw nsw i64 %597, %619
  %621 = trunc i64 %620 to i32
  br label %622

622:                                              ; preds = %617, %614
  %623 = phi i32 [ %621, %617 ], [ %439, %614 ]
  %624 = shl i32 %623, 1
  br label %Handler_0x1a30.exit5.i11

625:                                              ; preds = %Handler_0x1a30.exit4.i10
  %626 = and i32 %501, 15
  %627 = trunc nuw nsw i32 %626 to i8
  switch i8 %627, label %630 [
    i8 0, label %Handler_0x1a30.exit5.i11
    i8 1, label %628
  ]

628:                                              ; preds = %625
  %629 = lshr i32 %439, 1
  br label %Handler_0x1a30.exit5.i11

630:                                              ; preds = %625
  %631 = add nsw i32 %626, -1
  %632 = zext nneg i32 %631 to i64
  %633 = lshr i64 %597, %632
  %634 = lshr i64 %633, 1
  %635 = trunc nuw nsw i64 %634 to i32
  br label %Handler_0x1a30.exit5.i11

636:                                              ; preds = %Handler_0x1a30.exit4.i10
  unreachable

Handler_0x1a30.exit5.i11:                         ; preds = %630, %628, %625, %622, %614, %611, %609, %607, %605, %603, %601
  %637 = phi i32 [ %629, %628 ], [ %602, %601 ], [ %604, %603 ], [ %606, %605 ], [ %608, %607 ], [ %610, %609 ], [ %613, %611 ], [ %439, %614 ], [ %624, %622 ], [ %439, %625 ], [ %635, %630 ]
  store i32 %637, ptr %188, align 1
  %638 = load i64, ptr %391, align 1
  %639 = load i32, ptr %395, align 1
  %640 = zext i32 %639 to i64
  %641 = load i32, ptr %396, align 1
  %642 = trunc i32 %641 to i8
  %643 = getelementptr i8, ptr %4, i64 %638
  %644 = getelementptr i8, ptr %643, i64 %640
  store i8 %642, ptr %644, align 1
  %645 = load i64, ptr %397, align 1
  %646 = load i32, ptr %398, align 1
  %647 = trunc i32 %646 to i16
  %648 = getelementptr inbounds nuw i8, ptr %4, i64 %645
  store i16 %647, ptr %648, align 1
  %649 = load i16, ptr %447, align 1
  %650 = zext i16 %649 to i32
  store i32 %650, ptr %5, align 1
  store i32 66, ptr %6, align 1
  %651 = zext i32 %489 to i64
  switch i64 %452, label %687 [
    i64 0, label %652
    i64 1, label %654
    i64 2, label %656
    i64 3, label %658
    i64 4, label %660
    i64 5, label %662
    i64 6, label %665
    i64 7, label %676
  ]

652:                                              ; preds = %Handler_0x1a30.exit5.i11
  %653 = add i32 %489, %445
  br label %Handler_0x1a30.exit6.i

654:                                              ; preds = %Handler_0x1a30.exit5.i11
  %655 = sub i32 %489, %445
  br label %Handler_0x1a30.exit6.i

656:                                              ; preds = %Handler_0x1a30.exit5.i11
  %657 = and i32 %489, %445
  br label %Handler_0x1a30.exit6.i

658:                                              ; preds = %Handler_0x1a30.exit5.i11
  %659 = or i32 %489, %445
  br label %Handler_0x1a30.exit6.i

660:                                              ; preds = %Handler_0x1a30.exit5.i11
  %661 = xor i32 %489, %445
  br label %Handler_0x1a30.exit6.i

662:                                              ; preds = %Handler_0x1a30.exit5.i11
  %663 = and i32 %489, 65535
  %664 = xor i32 %663, 65535
  br label %Handler_0x1a30.exit6.i

665:                                              ; preds = %Handler_0x1a30.exit5.i11
  %666 = and i32 %445, 15
  %667 = trunc nuw nsw i32 %666 to i8
  switch i8 %667, label %668 [
    i8 0, label %Handler_0x1a30.exit6.i
    i8 1, label %673
  ]

668:                                              ; preds = %665
  %669 = add nsw i32 %666, -1
  %670 = zext nneg i32 %669 to i64
  %671 = shl nuw nsw i64 %651, %670
  %672 = trunc i64 %671 to i32
  br label %673

673:                                              ; preds = %668, %665
  %674 = phi i32 [ %672, %668 ], [ %489, %665 ]
  %675 = shl i32 %674, 1
  br label %Handler_0x1a30.exit6.i

676:                                              ; preds = %Handler_0x1a30.exit5.i11
  %677 = and i32 %445, 15
  %678 = trunc nuw nsw i32 %677 to i8
  switch i8 %678, label %681 [
    i8 0, label %Handler_0x1a30.exit6.i
    i8 1, label %679
  ]

679:                                              ; preds = %676
  %680 = lshr i32 %489, 1
  br label %Handler_0x1a30.exit6.i

681:                                              ; preds = %676
  %682 = add nsw i32 %677, -1
  %683 = zext nneg i32 %682 to i64
  %684 = lshr i64 %651, %683
  %685 = lshr i64 %684, 1
  %686 = trunc nuw nsw i64 %685 to i32
  br label %Handler_0x1a30.exit6.i

687:                                              ; preds = %Handler_0x1a30.exit5.i11
  unreachable

Handler_0x1a30.exit6.i:                           ; preds = %681, %679, %676, %673, %665, %662, %660, %658, %656, %654, %652
  %688 = phi i32 [ %680, %679 ], [ %653, %652 ], [ %655, %654 ], [ %657, %656 ], [ %659, %658 ], [ %661, %660 ], [ %664, %662 ], [ %489, %665 ], [ %675, %673 ], [ %489, %676 ], [ %686, %681 ]
  store i32 %688, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %689 = icmp ult i32 %441, %440
  br i1 %689, label %__block_stub_0.22.exit, label %inst_0x1dba.i7.i

inst_0x1dba.i7.i:                                 ; preds = %Handler_0x1a30.exit6.i
  tail call void @exit(i32 1) #5
  unreachable

__block_stub_0.22.exit:                           ; preds = %Handler_0x1a30.exit6.i
  %690 = load i64, ptr %61, align 1
  %691 = load i32, ptr %63, align 1
  %692 = trunc i32 %691 to i16
  %693 = getelementptr inbounds nuw i8, ptr %4, i64 %690
  store i16 %692, ptr %693, align 1
  store i16 12, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 14, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 66, ptr inttoptr (i64 99656 to ptr), align 2
  store i16 2, ptr inttoptr (i64 99660 to ptr), align 2
  store i16 81, ptr inttoptr (i64 99664 to ptr), align 2
  %694 = load i16, ptr %447, align 1
  %695 = zext i16 %694 to i32
  store i32 %695, ptr %5, align 1
  store i32 2, ptr %6, align 1
  %696 = zext i32 %688 to i64
  switch i64 %452, label %732 [
    i64 0, label %697
    i64 1, label %699
    i64 2, label %701
    i64 3, label %703
    i64 4, label %705
    i64 5, label %707
    i64 6, label %710
    i64 7, label %721
  ]

697:                                              ; preds = %__block_stub_0.22.exit
  %698 = add i32 %688, %445
  br label %Handler_0x1d90.exit.i15

699:                                              ; preds = %__block_stub_0.22.exit
  %700 = sub i32 %688, %445
  br label %Handler_0x1d90.exit.i15

701:                                              ; preds = %__block_stub_0.22.exit
  %702 = and i32 %688, %445
  br label %Handler_0x1d90.exit.i15

703:                                              ; preds = %__block_stub_0.22.exit
  %704 = or i32 %688, %445
  br label %Handler_0x1d90.exit.i15

705:                                              ; preds = %__block_stub_0.22.exit
  %706 = xor i32 %688, %445
  br label %Handler_0x1d90.exit.i15

707:                                              ; preds = %__block_stub_0.22.exit
  %708 = and i32 %688, 65535
  %709 = xor i32 %708, 65535
  br label %Handler_0x1d90.exit.i15

710:                                              ; preds = %__block_stub_0.22.exit
  %711 = and i32 %445, 15
  %712 = trunc nuw nsw i32 %711 to i8
  switch i8 %712, label %713 [
    i8 0, label %Handler_0x1d90.exit.i15
    i8 1, label %718
  ]

713:                                              ; preds = %710
  %714 = add nsw i32 %711, -1
  %715 = zext nneg i32 %714 to i64
  %716 = shl nuw nsw i64 %696, %715
  %717 = trunc i64 %716 to i32
  br label %718

718:                                              ; preds = %713, %710
  %719 = phi i32 [ %717, %713 ], [ %688, %710 ]
  %720 = shl i32 %719, 1
  br label %Handler_0x1d90.exit.i15

721:                                              ; preds = %__block_stub_0.22.exit
  %722 = and i32 %445, 15
  %723 = trunc nuw nsw i32 %722 to i8
  switch i8 %723, label %726 [
    i8 0, label %Handler_0x1d90.exit.i15
    i8 1, label %724
  ]

724:                                              ; preds = %721
  %725 = lshr i32 %688, 1
  br label %Handler_0x1d90.exit.i15

726:                                              ; preds = %721
  %727 = add nsw i32 %722, -1
  %728 = zext nneg i32 %727 to i64
  %729 = lshr i64 %696, %728
  %730 = lshr i64 %729, 1
  %731 = trunc nuw nsw i64 %730 to i32
  br label %Handler_0x1d90.exit.i15

732:                                              ; preds = %__block_stub_0.22.exit
  unreachable

Handler_0x1d90.exit.i15:                          ; preds = %726, %724, %721, %718, %710, %707, %705, %703, %701, %699, %697
  %733 = phi i32 [ %725, %724 ], [ %698, %697 ], [ %700, %699 ], [ %702, %701 ], [ %704, %703 ], [ %706, %705 ], [ %709, %707 ], [ %688, %710 ], [ %720, %718 ], [ %688, %721 ], [ %731, %726 ]
  store i32 %733, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %734 = load i64, ptr %61, align 1
  %735 = load i32, ptr %63, align 1
  %736 = trunc i32 %735 to i16
  %737 = getelementptr inbounds nuw i8, ptr %4, i64 %734
  store i16 %736, ptr %737, align 1
  %738 = load i16, ptr %399, align 1
  %739 = zext i16 %738 to i32
  %740 = load i16, ptr %498, align 1
  %741 = zext i16 %740 to i32
  store i32 %741, ptr %385, align 1
  switch i64 %506, label %777 [
    i64 0, label %742
    i64 1, label %744
    i64 2, label %746
    i64 3, label %748
    i64 4, label %750
    i64 5, label %752
    i64 6, label %755
    i64 7, label %766
  ]

742:                                              ; preds = %Handler_0x1d90.exit.i15
  %743 = add i32 %637, %543
  br label %Handler_0x1d90.exit3.i17

744:                                              ; preds = %Handler_0x1d90.exit.i15
  %745 = sub i32 %543, %637
  br label %Handler_0x1d90.exit3.i17

746:                                              ; preds = %Handler_0x1d90.exit.i15
  %747 = and i32 %637, %543
  br label %Handler_0x1d90.exit3.i17

748:                                              ; preds = %Handler_0x1d90.exit.i15
  %749 = or i32 %637, %543
  br label %Handler_0x1d90.exit3.i17

750:                                              ; preds = %Handler_0x1d90.exit.i15
  %751 = xor i32 %637, %543
  br label %Handler_0x1d90.exit3.i17

752:                                              ; preds = %Handler_0x1d90.exit.i15
  %753 = and i32 %543, 65535
  %754 = xor i32 %753, 65535
  br label %Handler_0x1d90.exit3.i17

755:                                              ; preds = %Handler_0x1d90.exit.i15
  %756 = and i32 %637, 15
  %757 = trunc nuw nsw i32 %756 to i8
  switch i8 %757, label %758 [
    i8 0, label %Handler_0x1d90.exit3.i17
    i8 1, label %763
  ]

758:                                              ; preds = %755
  %759 = add nsw i32 %756, -1
  %760 = zext nneg i32 %759 to i64
  %761 = shl nuw nsw i64 %559, %760
  %762 = trunc i64 %761 to i32
  br label %763

763:                                              ; preds = %758, %755
  %764 = phi i32 [ %762, %758 ], [ %543, %755 ]
  %765 = shl i32 %764, 1
  br label %Handler_0x1d90.exit3.i17

766:                                              ; preds = %Handler_0x1d90.exit.i15
  %767 = and i32 %637, 15
  %768 = trunc nuw nsw i32 %767 to i8
  switch i8 %768, label %771 [
    i8 0, label %Handler_0x1d90.exit3.i17
    i8 1, label %769
  ]

769:                                              ; preds = %766
  %770 = lshr i32 %543, 1
  br label %Handler_0x1d90.exit3.i17

771:                                              ; preds = %766
  %772 = add nsw i32 %767, -1
  %773 = zext nneg i32 %772 to i64
  %774 = lshr i64 %559, %773
  %775 = lshr i64 %774, 1
  %776 = trunc nuw nsw i64 %775 to i32
  br label %Handler_0x1d90.exit3.i17

777:                                              ; preds = %Handler_0x1d90.exit.i15
  unreachable

Handler_0x1d90.exit3.i17:                         ; preds = %771, %769, %766, %763, %755, %752, %750, %748, %746, %744, %742
  %778 = phi i32 [ %770, %769 ], [ %743, %742 ], [ %745, %744 ], [ %747, %746 ], [ %749, %748 ], [ %751, %750 ], [ %754, %752 ], [ %543, %755 ], [ %765, %763 ], [ %543, %766 ], [ %776, %771 ]
  store i32 %778, ptr %386, align 1
  store i32 %545, ptr %388, align 1
  %779 = load i64, ptr %391, align 1
  %780 = load i32, ptr %392, align 1
  %781 = zext i32 %780 to i64
  %782 = load i32, ptr %393, align 1
  %783 = trunc i32 %782 to i8
  %784 = getelementptr i8, ptr %4, i64 %779
  %785 = getelementptr i8, ptr %784, i64 %781
  store i8 %783, ptr %785, align 1
  %786 = zext i32 %778 to i64
  switch i64 %452, label %822 [
    i64 0, label %787
    i64 1, label %789
    i64 2, label %791
    i64 3, label %793
    i64 4, label %795
    i64 5, label %797
    i64 6, label %800
    i64 7, label %811
  ]

787:                                              ; preds = %Handler_0x1d90.exit3.i17
  %788 = add i32 %778, %637
  br label %Handler_0x1a30.exit4.i18

789:                                              ; preds = %Handler_0x1d90.exit3.i17
  %790 = sub i32 %778, %637
  br label %Handler_0x1a30.exit4.i18

791:                                              ; preds = %Handler_0x1d90.exit3.i17
  %792 = and i32 %778, %637
  br label %Handler_0x1a30.exit4.i18

793:                                              ; preds = %Handler_0x1d90.exit3.i17
  %794 = or i32 %778, %637
  br label %Handler_0x1a30.exit4.i18

795:                                              ; preds = %Handler_0x1d90.exit3.i17
  %796 = xor i32 %778, %637
  br label %Handler_0x1a30.exit4.i18

797:                                              ; preds = %Handler_0x1d90.exit3.i17
  %798 = and i32 %778, 65535
  %799 = xor i32 %798, 65535
  br label %Handler_0x1a30.exit4.i18

800:                                              ; preds = %Handler_0x1d90.exit3.i17
  %801 = and i32 %637, 15
  %802 = trunc nuw nsw i32 %801 to i8
  switch i8 %802, label %803 [
    i8 0, label %Handler_0x1a30.exit4.i18
    i8 1, label %808
  ]

803:                                              ; preds = %800
  %804 = add nsw i32 %801, -1
  %805 = zext nneg i32 %804 to i64
  %806 = shl nuw nsw i64 %786, %805
  %807 = trunc i64 %806 to i32
  br label %808

808:                                              ; preds = %803, %800
  %809 = phi i32 [ %807, %803 ], [ %778, %800 ]
  %810 = shl i32 %809, 1
  br label %Handler_0x1a30.exit4.i18

811:                                              ; preds = %Handler_0x1d90.exit3.i17
  %812 = and i32 %637, 15
  %813 = trunc nuw nsw i32 %812 to i8
  switch i8 %813, label %816 [
    i8 0, label %Handler_0x1a30.exit4.i18
    i8 1, label %814
  ]

814:                                              ; preds = %811
  %815 = lshr i32 %778, 1
  br label %Handler_0x1a30.exit4.i18

816:                                              ; preds = %811
  %817 = add nsw i32 %812, -1
  %818 = zext nneg i32 %817 to i64
  %819 = lshr i64 %786, %818
  %820 = lshr i64 %819, 1
  %821 = trunc nuw nsw i64 %820 to i32
  br label %Handler_0x1a30.exit4.i18

822:                                              ; preds = %Handler_0x1d90.exit3.i17
  unreachable

Handler_0x1a30.exit4.i18:                         ; preds = %816, %814, %811, %808, %800, %797, %795, %793, %791, %789, %787
  %823 = phi i32 [ %815, %814 ], [ %788, %787 ], [ %790, %789 ], [ %792, %791 ], [ %794, %793 ], [ %796, %795 ], [ %799, %797 ], [ %778, %800 ], [ %810, %808 ], [ %778, %811 ], [ %821, %816 ]
  store i32 %823, ptr %228, align 1
  store i32 8, ptr %187, align 1
  switch i64 %600, label %859 [
    i64 0, label %824
    i64 1, label %826
    i64 2, label %828
    i64 3, label %830
    i64 4, label %832
    i64 5, label %834
    i64 6, label %837
    i64 7, label %848
  ]

824:                                              ; preds = %Handler_0x1a30.exit4.i18
  %825 = add i32 %637, %439
  br label %__block_stub_0.12.exit

826:                                              ; preds = %Handler_0x1a30.exit4.i18
  %827 = sub i32 %439, %637
  br label %__block_stub_0.12.exit

828:                                              ; preds = %Handler_0x1a30.exit4.i18
  %829 = and i32 %637, %439
  br label %__block_stub_0.12.exit

830:                                              ; preds = %Handler_0x1a30.exit4.i18
  %831 = or i32 %637, %439
  br label %__block_stub_0.12.exit

832:                                              ; preds = %Handler_0x1a30.exit4.i18
  %833 = xor i32 %637, %439
  br label %__block_stub_0.12.exit

834:                                              ; preds = %Handler_0x1a30.exit4.i18
  %835 = and i32 %439, 65535
  %836 = xor i32 %835, 65535
  br label %__block_stub_0.12.exit

837:                                              ; preds = %Handler_0x1a30.exit4.i18
  %838 = and i32 %637, 15
  %839 = trunc nuw nsw i32 %838 to i8
  switch i8 %839, label %840 [
    i8 0, label %__block_stub_0.12.exit
    i8 1, label %845
  ]

840:                                              ; preds = %837
  %841 = add nsw i32 %838, -1
  %842 = zext nneg i32 %841 to i64
  %843 = shl nuw nsw i64 %597, %842
  %844 = trunc i64 %843 to i32
  br label %845

845:                                              ; preds = %840, %837
  %846 = phi i32 [ %844, %840 ], [ %439, %837 ]
  %847 = shl i32 %846, 1
  br label %__block_stub_0.12.exit

848:                                              ; preds = %Handler_0x1a30.exit4.i18
  %849 = and i32 %637, 15
  %850 = trunc nuw nsw i32 %849 to i8
  switch i8 %850, label %853 [
    i8 0, label %__block_stub_0.12.exit
    i8 1, label %851
  ]

851:                                              ; preds = %848
  %852 = lshr i32 %439, 1
  br label %__block_stub_0.12.exit

853:                                              ; preds = %848
  %854 = add nsw i32 %849, -1
  %855 = zext nneg i32 %854 to i64
  %856 = lshr i64 %597, %855
  %857 = lshr i64 %856, 1
  %858 = trunc nuw nsw i64 %857 to i32
  br label %__block_stub_0.12.exit

859:                                              ; preds = %Handler_0x1a30.exit4.i18
  unreachable

__block_stub_0.12.exit:                           ; preds = %853, %851, %848, %845, %837, %834, %832, %830, %828, %826, %824
  %860 = phi i32 [ %852, %851 ], [ %825, %824 ], [ %827, %826 ], [ %829, %828 ], [ %831, %830 ], [ %833, %832 ], [ %836, %834 ], [ %439, %837 ], [ %847, %845 ], [ %439, %848 ], [ %858, %853 ]
  store i32 %860, ptr %188, align 1
  %861 = load i64, ptr %391, align 1
  %862 = load i32, ptr %395, align 1
  %863 = zext i32 %862 to i64
  %864 = load i32, ptr %396, align 1
  %865 = trunc i32 %864 to i8
  %866 = getelementptr i8, ptr %4, i64 %861
  %867 = getelementptr i8, ptr %866, i64 %863
  store i8 %865, ptr %867, align 1
  %868 = load i64, ptr %397, align 1
  %869 = load i32, ptr %398, align 1
  %870 = trunc i32 %869 to i16
  %871 = getelementptr inbounds nuw i8, ptr %4, i64 %868
  store i16 %870, ptr %871, align 1
  %872 = load i16, ptr %447, align 1
  %873 = zext i16 %872 to i32
  store i32 %873, ptr %5, align 1
  %874 = zext i32 %733 to i64
  switch i64 %452, label %915 [
    i64 0, label %916
    i64 1, label %927
    i64 2, label %938
    i64 3, label %948
    i64 4, label %958
    i64 5, label %967
    i64 6, label %875
    i64 7, label %895
  ]

875:                                              ; preds = %__block_stub_0.12.exit
  %876 = and i32 %445, 15
  %877 = trunc nuw nsw i32 %876 to i8
  switch i8 %877, label %977 [
    i8 0, label %.thread193
    i8 1, label %.thread195
  ]

.thread195:                                       ; preds = %875
  %878 = shl i32 %733, 1
  %879 = load i64, ptr %61, align 1
  %880 = load i32, ptr %63, align 1
  %881 = trunc i32 %880 to i16
  %882 = getelementptr inbounds nuw i8, ptr %4, i64 %879
  store i16 %881, ptr %882, align 1
  %883 = load i16, ptr %400, align 1
  %884 = load i32, ptr %71, align 1
  %885 = load i16, ptr %447, align 1
  %886 = zext i16 %885 to i32
  store i32 %886, ptr %5, align 1
  br label %992

.thread193:                                       ; preds = %875
  %887 = load i64, ptr %61, align 1
  %888 = load i32, ptr %63, align 1
  %889 = trunc i32 %888 to i16
  %890 = getelementptr inbounds nuw i8, ptr %4, i64 %887
  store i16 %889, ptr %890, align 1
  %891 = load i16, ptr %400, align 1
  %892 = load i32, ptr %71, align 1
  %893 = load i16, ptr %447, align 1
  %894 = zext i16 %893 to i32
  store i32 %894, ptr %5, align 1
  br label %Handler_0x1d90.exit.i26

895:                                              ; preds = %__block_stub_0.12.exit
  %896 = and i32 %445, 15
  %897 = trunc nuw nsw i32 %896 to i8
  switch i8 %897, label %997 [
    i8 0, label %.thread196
    i8 1, label %.thread198
  ]

.thread196:                                       ; preds = %895
  %898 = load i64, ptr %61, align 1
  %899 = load i32, ptr %63, align 1
  %900 = trunc i32 %899 to i16
  %901 = getelementptr inbounds nuw i8, ptr %4, i64 %898
  store i16 %900, ptr %901, align 1
  %902 = load i16, ptr %400, align 1
  %903 = load i32, ptr %71, align 1
  %904 = load i16, ptr %447, align 1
  %905 = zext i16 %904 to i32
  store i32 %905, ptr %5, align 1
  br label %Handler_0x1d90.exit.i26

.thread198:                                       ; preds = %895
  %906 = lshr i32 %733, 2
  %907 = load i64, ptr %61, align 1
  %908 = load i32, ptr %63, align 1
  %909 = trunc i32 %908 to i16
  %910 = getelementptr inbounds nuw i8, ptr %4, i64 %907
  store i16 %909, ptr %910, align 1
  %911 = load i16, ptr %400, align 1
  %912 = load i32, ptr %71, align 1
  %913 = load i16, ptr %447, align 1
  %914 = zext i16 %913 to i32
  store i32 %914, ptr %5, align 1
  br label %Handler_0x1d90.exit.i26

915:                                              ; preds = %__block_stub_0.12.exit
  unreachable

916:                                              ; preds = %__block_stub_0.12.exit
  %917 = load i64, ptr %61, align 1
  %918 = load i32, ptr %63, align 1
  %919 = trunc i32 %918 to i16
  %920 = getelementptr inbounds nuw i8, ptr %4, i64 %917
  store i16 %919, ptr %920, align 1
  %921 = load i16, ptr %400, align 1
  %922 = load i32, ptr %71, align 1
  %923 = load i16, ptr %447, align 1
  %924 = zext i16 %923 to i32
  store i32 %924, ptr %5, align 1
  %925 = shl i32 %445, 1
  %926 = add i32 %733, %925
  br label %Handler_0x1d90.exit.i26

927:                                              ; preds = %__block_stub_0.12.exit
  %928 = load i64, ptr %61, align 1
  %929 = load i32, ptr %63, align 1
  %930 = trunc i32 %929 to i16
  %931 = getelementptr inbounds nuw i8, ptr %4, i64 %928
  store i16 %930, ptr %931, align 1
  %932 = load i16, ptr %400, align 1
  %933 = load i32, ptr %71, align 1
  %934 = load i16, ptr %447, align 1
  %935 = zext i16 %934 to i32
  store i32 %935, ptr %5, align 1
  %936 = shl i32 %445, 1
  %937 = sub i32 %733, %936
  br label %Handler_0x1d90.exit.i26

938:                                              ; preds = %__block_stub_0.12.exit
  %939 = and i32 %733, %445
  %940 = load i64, ptr %61, align 1
  %941 = load i32, ptr %63, align 1
  %942 = trunc i32 %941 to i16
  %943 = getelementptr inbounds nuw i8, ptr %4, i64 %940
  store i16 %942, ptr %943, align 1
  %944 = load i16, ptr %400, align 1
  %945 = load i32, ptr %71, align 1
  %946 = load i16, ptr %447, align 1
  %947 = zext i16 %946 to i32
  store i32 %947, ptr %5, align 1
  br label %Handler_0x1d90.exit.i26

948:                                              ; preds = %__block_stub_0.12.exit
  %949 = or i32 %733, %445
  %950 = load i64, ptr %61, align 1
  %951 = load i32, ptr %63, align 1
  %952 = trunc i32 %951 to i16
  %953 = getelementptr inbounds nuw i8, ptr %4, i64 %950
  store i16 %952, ptr %953, align 1
  %954 = load i16, ptr %400, align 1
  %955 = load i32, ptr %71, align 1
  %956 = load i16, ptr %447, align 1
  %957 = zext i16 %956 to i32
  store i32 %957, ptr %5, align 1
  br label %Handler_0x1d90.exit.i26

958:                                              ; preds = %__block_stub_0.12.exit
  %959 = load i64, ptr %61, align 1
  %960 = load i32, ptr %63, align 1
  %961 = trunc i32 %960 to i16
  %962 = getelementptr inbounds nuw i8, ptr %4, i64 %959
  store i16 %961, ptr %962, align 1
  %963 = load i16, ptr %400, align 1
  %964 = load i32, ptr %71, align 1
  %965 = load i16, ptr %447, align 1
  %966 = zext i16 %965 to i32
  store i32 %966, ptr %5, align 1
  br label %Handler_0x1d90.exit.i26

967:                                              ; preds = %__block_stub_0.12.exit
  %968 = and i32 %733, 65535
  %969 = load i64, ptr %61, align 1
  %970 = load i32, ptr %63, align 1
  %971 = trunc i32 %970 to i16
  %972 = getelementptr inbounds nuw i8, ptr %4, i64 %969
  store i16 %971, ptr %972, align 1
  %973 = load i16, ptr %400, align 1
  %974 = load i32, ptr %71, align 1
  %975 = load i16, ptr %447, align 1
  %976 = zext i16 %975 to i32
  store i32 %976, ptr %5, align 1
  br label %Handler_0x1d90.exit.i26

977:                                              ; preds = %875
  %978 = add nsw i32 %876, -1
  %979 = zext nneg i32 %978 to i64
  %980 = shl nuw nsw i64 %874, %979
  %981 = shl nuw i64 %980, 1
  %982 = load i64, ptr %61, align 1
  %983 = load i32, ptr %63, align 1
  %984 = trunc i32 %983 to i16
  %985 = getelementptr inbounds nuw i8, ptr %4, i64 %982
  store i16 %984, ptr %985, align 1
  %986 = load i16, ptr %400, align 1
  %987 = load i32, ptr %71, align 1
  %988 = load i16, ptr %447, align 1
  %989 = zext i16 %988 to i32
  store i32 %989, ptr %5, align 1
  %990 = shl i64 %981, %979
  %991 = trunc i64 %990 to i32
  br label %992

992:                                              ; preds = %977, %.thread195
  %993 = phi i32 [ %987, %977 ], [ %884, %.thread195 ]
  %994 = phi i16 [ %986, %977 ], [ %883, %.thread195 ]
  %995 = phi i32 [ %991, %977 ], [ %878, %.thread195 ]
  %996 = shl i32 %995, 1
  br label %Handler_0x1d90.exit.i26

997:                                              ; preds = %895
  %998 = add nsw i32 %896, -1
  %999 = zext nneg i32 %998 to i64
  %1000 = lshr i64 %874, %999
  %1001 = lshr i64 %1000, 1
  %1002 = load i64, ptr %61, align 1
  %1003 = load i32, ptr %63, align 1
  %1004 = trunc i32 %1003 to i16
  %1005 = getelementptr inbounds nuw i8, ptr %4, i64 %1002
  store i16 %1004, ptr %1005, align 1
  %1006 = load i16, ptr %400, align 1
  %1007 = load i32, ptr %71, align 1
  %1008 = load i16, ptr %447, align 1
  %1009 = zext i16 %1008 to i32
  store i32 %1009, ptr %5, align 1
  %1010 = lshr i64 %1001, %999
  %1011 = lshr i64 %1010, 1
  %1012 = trunc nuw nsw i64 %1011 to i32
  br label %Handler_0x1d90.exit.i26

Handler_0x1d90.exit.i26:                          ; preds = %997, %992, %967, %958, %948, %938, %927, %916, %.thread198, %.thread196, %.thread193
  %1013 = phi i32 [ %912, %.thread198 ], [ %922, %916 ], [ %933, %927 ], [ %945, %938 ], [ %955, %948 ], [ %964, %958 ], [ %974, %967 ], [ %903, %.thread196 ], [ %993, %992 ], [ %892, %.thread193 ], [ %1007, %997 ]
  %1014 = phi i16 [ %911, %.thread198 ], [ %921, %916 ], [ %932, %927 ], [ %944, %938 ], [ %954, %948 ], [ %963, %958 ], [ %973, %967 ], [ %902, %.thread196 ], [ %994, %992 ], [ %891, %.thread193 ], [ %1006, %997 ]
  %1015 = phi i32 [ %906, %.thread198 ], [ %926, %916 ], [ %937, %927 ], [ %939, %938 ], [ %949, %948 ], [ %733, %958 ], [ %968, %967 ], [ %733, %.thread196 ], [ %996, %992 ], [ %733, %.thread193 ], [ %1012, %997 ]
  %1016 = zext i16 %1014 to i32
  %1017 = trunc i32 %1013 to i16
  %1018 = load i64, ptr %61, align 1
  %1019 = load i32, ptr %63, align 1
  %1020 = trunc i32 %1019 to i16
  %1021 = getelementptr inbounds nuw i8, ptr %4, i64 %1018
  store i16 %1020, ptr %1021, align 1
  %1022 = load i32, ptr %124, align 1
  %1023 = and i32 %1022, 255
  %1024 = load i32, ptr %127, align 1
  %1025 = load i64, ptr %236, align 1
  %1026 = add i64 %1025, -6368
  %1027 = tail call i64 @llvm.fshl.i64(i64 %1026, i64 %1026, i64 60)
  switch i64 %1027, label %1063 [
    i64 0, label %1028
    i64 1, label %1030
    i64 2, label %1032
    i64 3, label %1034
    i64 4, label %1036
    i64 5, label %1038
    i64 6, label %1041
    i64 7, label %1052
  ]

1028:                                             ; preds = %Handler_0x1d90.exit.i26
  %1029 = add i32 %1024, %439
  br label %__block_stub_0.10.exit

1030:                                             ; preds = %Handler_0x1d90.exit.i26
  %1031 = sub i32 %439, %1024
  br label %__block_stub_0.10.exit

1032:                                             ; preds = %Handler_0x1d90.exit.i26
  %1033 = and i32 %1024, %439
  br label %__block_stub_0.10.exit

1034:                                             ; preds = %Handler_0x1d90.exit.i26
  %1035 = or i32 %1024, %439
  br label %__block_stub_0.10.exit

1036:                                             ; preds = %Handler_0x1d90.exit.i26
  %1037 = xor i32 %1024, %439
  br label %__block_stub_0.10.exit

1038:                                             ; preds = %Handler_0x1d90.exit.i26
  %1039 = and i32 %439, 65535
  %1040 = xor i32 %1039, 65535
  br label %__block_stub_0.10.exit

1041:                                             ; preds = %Handler_0x1d90.exit.i26
  %1042 = and i32 %1024, 15
  %1043 = trunc nuw nsw i32 %1042 to i8
  switch i8 %1043, label %1044 [
    i8 0, label %__block_stub_0.10.exit
    i8 1, label %1049
  ]

1044:                                             ; preds = %1041
  %1045 = add nsw i32 %1042, -1
  %1046 = zext nneg i32 %1045 to i64
  %1047 = shl nuw nsw i64 %597, %1046
  %1048 = trunc i64 %1047 to i32
  br label %1049

1049:                                             ; preds = %1044, %1041
  %1050 = phi i32 [ %1048, %1044 ], [ %439, %1041 ]
  %1051 = shl i32 %1050, 1
  br label %__block_stub_0.10.exit

1052:                                             ; preds = %Handler_0x1d90.exit.i26
  %1053 = and i32 %1024, 15
  %1054 = trunc nuw nsw i32 %1053 to i8
  switch i8 %1054, label %1057 [
    i8 0, label %__block_stub_0.10.exit
    i8 1, label %1055
  ]

1055:                                             ; preds = %1052
  %1056 = lshr i32 %439, 1
  br label %__block_stub_0.10.exit

1057:                                             ; preds = %1052
  %1058 = add nsw i32 %1053, -1
  %1059 = zext nneg i32 %1058 to i64
  %1060 = lshr i64 %597, %1059
  %1061 = lshr i64 %1060, 1
  %1062 = trunc nuw nsw i64 %1061 to i32
  br label %__block_stub_0.10.exit

1063:                                             ; preds = %Handler_0x1d90.exit.i26
  unreachable

__block_stub_0.10.exit:                           ; preds = %1057, %1055, %1052, %1049, %1041, %1038, %1036, %1034, %1032, %1030, %1028
  %1064 = phi i32 [ %1056, %1055 ], [ %1029, %1028 ], [ %1031, %1030 ], [ %1033, %1032 ], [ %1035, %1034 ], [ %1037, %1036 ], [ %1040, %1038 ], [ %439, %1041 ], [ %1051, %1049 ], [ %439, %1052 ], [ %1062, %1057 ]
  %1065 = load i32, ptr %402, align 1
  %1066 = lshr i32 %1065, 15
  %1067 = trunc i32 %1066 to i8
  %1068 = and i8 %1067, 1
  %1069 = lshr i32 %1065, 16
  %1070 = trunc i32 %1069 to i8
  %1071 = and i8 %1070, 1
  store i16 %1017, ptr %401, align 1
  %1072 = load i16, ptr %447, align 1
  %1073 = zext i16 %1072 to i32
  store i32 %1073, ptr %5, align 1
  %1074 = zext i32 %1015 to i64
  switch i64 %452, label %1110 [
    i64 0, label %1075
    i64 1, label %1077
    i64 2, label %1079
    i64 3, label %1081
    i64 4, label %1083
    i64 5, label %1085
    i64 6, label %1088
    i64 7, label %1099
  ]

1075:                                             ; preds = %__block_stub_0.10.exit
  %1076 = add i32 %1015, %445
  br label %Handler_0x1d90.exit.i30

1077:                                             ; preds = %__block_stub_0.10.exit
  %1078 = sub i32 %1015, %445
  br label %Handler_0x1d90.exit.i30

1079:                                             ; preds = %__block_stub_0.10.exit
  %1080 = and i32 %1015, %445
  br label %Handler_0x1d90.exit.i30

1081:                                             ; preds = %__block_stub_0.10.exit
  %1082 = or i32 %1015, %445
  br label %Handler_0x1d90.exit.i30

1083:                                             ; preds = %__block_stub_0.10.exit
  %1084 = xor i32 %1015, %445
  br label %Handler_0x1d90.exit.i30

1085:                                             ; preds = %__block_stub_0.10.exit
  %1086 = and i32 %1015, 65535
  %1087 = xor i32 %1086, 65535
  br label %Handler_0x1d90.exit.i30

1088:                                             ; preds = %__block_stub_0.10.exit
  %1089 = and i32 %445, 15
  %1090 = trunc nuw nsw i32 %1089 to i8
  switch i8 %1090, label %1091 [
    i8 0, label %Handler_0x1d90.exit.i30
    i8 1, label %1096
  ]

1091:                                             ; preds = %1088
  %1092 = add nsw i32 %1089, -1
  %1093 = zext nneg i32 %1092 to i64
  %1094 = shl nuw nsw i64 %1074, %1093
  %1095 = trunc i64 %1094 to i32
  br label %1096

1096:                                             ; preds = %1091, %1088
  %1097 = phi i32 [ %1095, %1091 ], [ %1015, %1088 ]
  %1098 = shl i32 %1097, 1
  br label %Handler_0x1d90.exit.i30

1099:                                             ; preds = %__block_stub_0.10.exit
  %1100 = and i32 %445, 15
  %1101 = trunc nuw nsw i32 %1100 to i8
  switch i8 %1101, label %1104 [
    i8 0, label %Handler_0x1d90.exit.i30
    i8 1, label %1102
  ]

1102:                                             ; preds = %1099
  %1103 = lshr i32 %1015, 1
  br label %Handler_0x1d90.exit.i30

1104:                                             ; preds = %1099
  %1105 = add nsw i32 %1100, -1
  %1106 = zext nneg i32 %1105 to i64
  %1107 = lshr i64 %1074, %1106
  %1108 = lshr i64 %1107, 1
  %1109 = trunc nuw nsw i64 %1108 to i32
  br label %Handler_0x1d90.exit.i30

1110:                                             ; preds = %__block_stub_0.10.exit
  unreachable

Handler_0x1d90.exit.i30:                          ; preds = %1104, %1102, %1099, %1096, %1088, %1085, %1083, %1081, %1079, %1077, %1075
  %1111 = phi i32 [ %1103, %1102 ], [ %1076, %1075 ], [ %1078, %1077 ], [ %1080, %1079 ], [ %1082, %1081 ], [ %1084, %1083 ], [ %1087, %1085 ], [ %1015, %1088 ], [ %1098, %1096 ], [ %1015, %1099 ], [ %1109, %1104 ]
  store i32 %1111, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %1112 = load i64, ptr %61, align 1
  %1113 = load i32, ptr %63, align 1
  %1114 = trunc i32 %1113 to i16
  %1115 = getelementptr inbounds nuw i8, ptr %4, i64 %1112
  store i16 %1114, ptr %1115, align 1
  store i32 0, ptr %67, align 1
  store i32 %1016, ptr %122, align 1
  store i32 0, ptr %123, align 1
  store i32 %739, ptr %404, align 1
  store i32 %1023, ptr %124, align 1
  %1116 = zext i32 %1064 to i64
  %1117 = load i64, ptr %405, align 1
  %1118 = add i64 %1117, -6368
  %1119 = tail call i64 @llvm.fshl.i64(i64 %1118, i64 %1118, i64 60)
  switch i64 %1119, label %1155 [
    i64 0, label %1120
    i64 1, label %1122
    i64 2, label %1124
    i64 3, label %1126
    i64 4, label %1128
    i64 5, label %1130
    i64 6, label %1133
    i64 7, label %1144
  ]

1120:                                             ; preds = %Handler_0x1d90.exit.i30
  %1121 = add i32 %1064, %1024
  br label %__block_stub_0.16.exit

1122:                                             ; preds = %Handler_0x1d90.exit.i30
  %1123 = sub i32 %1064, %1024
  br label %__block_stub_0.16.exit

1124:                                             ; preds = %Handler_0x1d90.exit.i30
  %1125 = and i32 %1064, %1024
  br label %__block_stub_0.16.exit

1126:                                             ; preds = %Handler_0x1d90.exit.i30
  %1127 = or i32 %1064, %1024
  br label %__block_stub_0.16.exit

1128:                                             ; preds = %Handler_0x1d90.exit.i30
  %1129 = xor i32 %1064, %1024
  br label %__block_stub_0.16.exit

1130:                                             ; preds = %Handler_0x1d90.exit.i30
  %1131 = and i32 %1064, 65535
  %1132 = xor i32 %1131, 65535
  br label %__block_stub_0.16.exit

1133:                                             ; preds = %Handler_0x1d90.exit.i30
  %1134 = and i32 %1024, 15
  %1135 = trunc nuw nsw i32 %1134 to i8
  switch i8 %1135, label %1136 [
    i8 0, label %__block_stub_0.16.exit
    i8 1, label %1141
  ]

1136:                                             ; preds = %1133
  %1137 = add nsw i32 %1134, -1
  %1138 = zext nneg i32 %1137 to i64
  %1139 = shl nuw nsw i64 %1116, %1138
  %1140 = trunc i64 %1139 to i32
  br label %1141

1141:                                             ; preds = %1136, %1133
  %1142 = phi i32 [ %1140, %1136 ], [ %1064, %1133 ]
  %1143 = shl i32 %1142, 1
  br label %__block_stub_0.16.exit

1144:                                             ; preds = %Handler_0x1d90.exit.i30
  %1145 = and i32 %1024, 15
  %1146 = trunc nuw nsw i32 %1145 to i8
  switch i8 %1146, label %1149 [
    i8 0, label %__block_stub_0.16.exit
    i8 1, label %1147
  ]

1147:                                             ; preds = %1144
  %1148 = lshr i32 %1064, 1
  br label %__block_stub_0.16.exit

1149:                                             ; preds = %1144
  %1150 = add nsw i32 %1145, -1
  %1151 = zext nneg i32 %1150 to i64
  %1152 = lshr i64 %1116, %1151
  %1153 = lshr i64 %1152, 1
  %1154 = trunc nuw nsw i64 %1153 to i32
  br label %__block_stub_0.16.exit

1155:                                             ; preds = %Handler_0x1d90.exit.i30
  unreachable

__block_stub_0.16.exit:                           ; preds = %1149, %1147, %1144, %1141, %1133, %1130, %1128, %1126, %1124, %1122, %1120
  %1156 = phi i32 [ %1148, %1147 ], [ %1121, %1120 ], [ %1123, %1122 ], [ %1125, %1124 ], [ %1127, %1126 ], [ %1129, %1128 ], [ %1132, %1130 ], [ %1064, %1133 ], [ %1143, %1141 ], [ %1064, %1144 ], [ %1154, %1149 ]
  store i32 %1156, ptr %129, align 1
  %1157 = and i32 %1065, 65535
  %1158 = icmp eq i32 %1157, 0
  %1159 = zext i1 %1158 to i8
  store i8 %1159, ptr %328, align 1
  store i8 %1068, ptr %333, align 1
  store i8 %1071, ptr %403, align 1
  store i32 %438, ptr %68, align 1
  store i16 %1017, ptr %337, align 1
  store i16 12, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99656 to ptr), align 2
  store i16 2, ptr inttoptr (i64 99660 to ptr), align 2
  store i16 90, ptr inttoptr (i64 99664 to ptr), align 2
  %1160 = load i64, ptr %0, align 1
  %1161 = getelementptr inbounds nuw i8, ptr %4, i64 %1160
  %1162 = load i16, ptr %1161, align 1
  %1163 = zext i16 %1162 to i32
  store i32 %1163, ptr %5, align 1
  store i32 2, ptr %6, align 1
  %1164 = load i32, ptr %7, align 1
  %1165 = zext i32 %1111 to i64
  %1166 = load i64, ptr %12, align 1
  %1167 = add i64 %1166, -6368
  %1168 = tail call i64 @llvm.fshl.i64(i64 %1167, i64 %1167, i64 60)
  switch i64 %1168, label %1204 [
    i64 0, label %1169
    i64 1, label %1171
    i64 2, label %1173
    i64 3, label %1175
    i64 4, label %1177
    i64 5, label %1179
    i64 6, label %1182
    i64 7, label %1193
  ]

1169:                                             ; preds = %__block_stub_0.16.exit
  %1170 = add i32 %1164, %1111
  br label %Handler_0x1a30.exit.i33

1171:                                             ; preds = %__block_stub_0.16.exit
  %1172 = sub i32 %1111, %1164
  br label %Handler_0x1a30.exit.i33

1173:                                             ; preds = %__block_stub_0.16.exit
  %1174 = and i32 %1164, %1111
  br label %Handler_0x1a30.exit.i33

1175:                                             ; preds = %__block_stub_0.16.exit
  %1176 = or i32 %1164, %1111
  br label %Handler_0x1a30.exit.i33

1177:                                             ; preds = %__block_stub_0.16.exit
  %1178 = xor i32 %1164, %1111
  br label %Handler_0x1a30.exit.i33

1179:                                             ; preds = %__block_stub_0.16.exit
  %1180 = and i32 %1111, 65535
  %1181 = xor i32 %1180, 65535
  br label %Handler_0x1a30.exit.i33

1182:                                             ; preds = %__block_stub_0.16.exit
  %1183 = and i32 %1164, 15
  %1184 = trunc nuw nsw i32 %1183 to i8
  switch i8 %1184, label %1185 [
    i8 0, label %Handler_0x1a30.exit.i33
    i8 1, label %1190
  ]

1185:                                             ; preds = %1182
  %1186 = add nsw i32 %1183, -1
  %1187 = zext nneg i32 %1186 to i64
  %1188 = shl nuw nsw i64 %1165, %1187
  %1189 = trunc i64 %1188 to i32
  br label %1190

1190:                                             ; preds = %1185, %1182
  %1191 = phi i32 [ %1189, %1185 ], [ %1111, %1182 ]
  %1192 = shl i32 %1191, 1
  br label %Handler_0x1a30.exit.i33

1193:                                             ; preds = %__block_stub_0.16.exit
  %1194 = and i32 %1164, 15
  %1195 = trunc nuw nsw i32 %1194 to i8
  switch i8 %1195, label %1198 [
    i8 0, label %Handler_0x1a30.exit.i33
    i8 1, label %1196
  ]

1196:                                             ; preds = %1193
  %1197 = lshr i32 %1111, 1
  br label %Handler_0x1a30.exit.i33

1198:                                             ; preds = %1193
  %1199 = add nsw i32 %1194, -1
  %1200 = zext nneg i32 %1199 to i64
  %1201 = lshr i64 %1165, %1200
  %1202 = lshr i64 %1201, 1
  %1203 = trunc nuw nsw i64 %1202 to i32
  br label %Handler_0x1a30.exit.i33

1204:                                             ; preds = %__block_stub_0.16.exit
  unreachable

Handler_0x1a30.exit.i33:                          ; preds = %1198, %1196, %1193, %1190, %1182, %1179, %1177, %1175, %1173, %1171, %1169
  %1205 = phi i32 [ %1197, %1196 ], [ %1170, %1169 ], [ %1172, %1171 ], [ %1174, %1173 ], [ %1176, %1175 ], [ %1178, %1177 ], [ %1181, %1179 ], [ %1111, %1182 ], [ %1192, %1190 ], [ %1111, %1193 ], [ %1203, %1198 ]
  store i32 %1205, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %1206 = load i32, ptr %56, align 1
  %1207 = load i32, ptr %58, align 1
  %1208 = icmp ugt i32 %1206, %1207
  br i1 %1208, label %inst_0x1dba.i.i35, label %__block_stub_0.14.exit

inst_0x1dba.i.i35:                                ; preds = %Handler_0x1a30.exit.i33
  tail call void @exit(i32 1) #5
  unreachable

__block_stub_0.14.exit:                           ; preds = %Handler_0x1a30.exit.i33
  %1209 = load i64, ptr %61, align 1
  %1210 = load i32, ptr %63, align 1
  %1211 = trunc i32 %1210 to i16
  %1212 = getelementptr inbounds nuw i8, ptr %4, i64 %1209
  store i16 %1211, ptr %1212, align 1
  %1213 = load i16, ptr %1161, align 1
  %1214 = zext i16 %1213 to i32
  store i32 %1214, ptr %5, align 1
  store i32 3, ptr %6, align 1
  %1215 = zext i32 %1205 to i64
  switch i64 %1168, label %1251 [
    i64 0, label %1216
    i64 1, label %1218
    i64 2, label %1220
    i64 3, label %1222
    i64 4, label %1224
    i64 5, label %1226
    i64 6, label %1229
    i64 7, label %1240
  ]

1216:                                             ; preds = %__block_stub_0.14.exit
  %1217 = add i32 %1205, %1164
  br label %Handler_0x1d90.exit.i37

1218:                                             ; preds = %__block_stub_0.14.exit
  %1219 = sub i32 %1205, %1164
  br label %Handler_0x1d90.exit.i37

1220:                                             ; preds = %__block_stub_0.14.exit
  %1221 = and i32 %1205, %1164
  br label %Handler_0x1d90.exit.i37

1222:                                             ; preds = %__block_stub_0.14.exit
  %1223 = or i32 %1205, %1164
  br label %Handler_0x1d90.exit.i37

1224:                                             ; preds = %__block_stub_0.14.exit
  %1225 = xor i32 %1205, %1164
  br label %Handler_0x1d90.exit.i37

1226:                                             ; preds = %__block_stub_0.14.exit
  %1227 = and i32 %1205, 65535
  %1228 = xor i32 %1227, 65535
  br label %Handler_0x1d90.exit.i37

1229:                                             ; preds = %__block_stub_0.14.exit
  %1230 = and i32 %1164, 15
  %1231 = trunc nuw nsw i32 %1230 to i8
  switch i8 %1231, label %1232 [
    i8 0, label %Handler_0x1d90.exit.i37
    i8 1, label %1237
  ]

1232:                                             ; preds = %1229
  %1233 = add nsw i32 %1230, -1
  %1234 = zext nneg i32 %1233 to i64
  %1235 = shl nuw nsw i64 %1215, %1234
  %1236 = trunc i64 %1235 to i32
  br label %1237

1237:                                             ; preds = %1232, %1229
  %1238 = phi i32 [ %1236, %1232 ], [ %1205, %1229 ]
  %1239 = shl i32 %1238, 1
  br label %Handler_0x1d90.exit.i37

1240:                                             ; preds = %__block_stub_0.14.exit
  %1241 = and i32 %1164, 15
  %1242 = trunc nuw nsw i32 %1241 to i8
  switch i8 %1242, label %1245 [
    i8 0, label %Handler_0x1d90.exit.i37
    i8 1, label %1243
  ]

1243:                                             ; preds = %1240
  %1244 = lshr i32 %1205, 1
  br label %Handler_0x1d90.exit.i37

1245:                                             ; preds = %1240
  %1246 = add nsw i32 %1241, -1
  %1247 = zext nneg i32 %1246 to i64
  %1248 = lshr i64 %1215, %1247
  %1249 = lshr i64 %1248, 1
  %1250 = trunc nuw nsw i64 %1249 to i32
  br label %Handler_0x1d90.exit.i37

1251:                                             ; preds = %__block_stub_0.14.exit
  unreachable

Handler_0x1d90.exit.i37:                          ; preds = %1245, %1243, %1240, %1237, %1229, %1226, %1224, %1222, %1220, %1218, %1216
  %1252 = phi i32 [ %1244, %1243 ], [ %1217, %1216 ], [ %1219, %1218 ], [ %1221, %1220 ], [ %1223, %1222 ], [ %1225, %1224 ], [ %1228, %1226 ], [ %1205, %1229 ], [ %1239, %1237 ], [ %1205, %1240 ], [ %1250, %1245 ]
  %1253 = load i64, ptr %61, align 1
  %1254 = load i32, ptr %63, align 1
  %1255 = trunc i32 %1254 to i16
  %1256 = getelementptr inbounds nuw i8, ptr %4, i64 %1253
  store i16 %1255, ptr %1256, align 1
  store i32 %739, ptr %122, align 1
  %1257 = zext i32 %1156 to i64
  switch i64 %600, label %1293 [
    i64 0, label %1258
    i64 1, label %1260
    i64 2, label %1262
    i64 3, label %1264
    i64 4, label %1266
    i64 5, label %1268
    i64 6, label %1271
    i64 7, label %1282
  ]

1258:                                             ; preds = %Handler_0x1d90.exit.i37
  %1259 = add i32 %1156, %1024
  br label %__block_stub_0.23.exit

1260:                                             ; preds = %Handler_0x1d90.exit.i37
  %1261 = sub i32 %1156, %1024
  br label %__block_stub_0.23.exit

1262:                                             ; preds = %Handler_0x1d90.exit.i37
  %1263 = and i32 %1156, %1024
  br label %__block_stub_0.23.exit

1264:                                             ; preds = %Handler_0x1d90.exit.i37
  %1265 = or i32 %1156, %1024
  br label %__block_stub_0.23.exit

1266:                                             ; preds = %Handler_0x1d90.exit.i37
  %1267 = xor i32 %1156, %1024
  br label %__block_stub_0.23.exit

1268:                                             ; preds = %Handler_0x1d90.exit.i37
  %1269 = and i32 %1156, 65535
  %1270 = xor i32 %1269, 65535
  br label %__block_stub_0.23.exit

1271:                                             ; preds = %Handler_0x1d90.exit.i37
  %1272 = and i32 %1024, 15
  %1273 = trunc nuw nsw i32 %1272 to i8
  switch i8 %1273, label %1274 [
    i8 0, label %__block_stub_0.23.exit
    i8 1, label %1279
  ]

1274:                                             ; preds = %1271
  %1275 = add nsw i32 %1272, -1
  %1276 = zext nneg i32 %1275 to i64
  %1277 = shl nuw nsw i64 %1257, %1276
  %1278 = trunc i64 %1277 to i32
  br label %1279

1279:                                             ; preds = %1274, %1271
  %1280 = phi i32 [ %1278, %1274 ], [ %1156, %1271 ]
  %1281 = shl i32 %1280, 1
  br label %__block_stub_0.23.exit

1282:                                             ; preds = %Handler_0x1d90.exit.i37
  %1283 = and i32 %1024, 15
  %1284 = trunc nuw nsw i32 %1283 to i8
  switch i8 %1284, label %1287 [
    i8 0, label %__block_stub_0.23.exit
    i8 1, label %1285
  ]

1285:                                             ; preds = %1282
  %1286 = lshr i32 %1156, 1
  br label %__block_stub_0.23.exit

1287:                                             ; preds = %1282
  %1288 = add nsw i32 %1283, -1
  %1289 = zext nneg i32 %1288 to i64
  %1290 = lshr i64 %1257, %1289
  %1291 = lshr i64 %1290, 1
  %1292 = trunc nuw nsw i64 %1291 to i32
  br label %__block_stub_0.23.exit

1293:                                             ; preds = %Handler_0x1d90.exit.i37
  unreachable

__block_stub_0.23.exit:                           ; preds = %1287, %1285, %1282, %1279, %1271, %1268, %1266, %1264, %1262, %1260, %1258
  %1294 = phi i32 [ %1286, %1285 ], [ %1259, %1258 ], [ %1261, %1260 ], [ %1263, %1262 ], [ %1265, %1264 ], [ %1267, %1266 ], [ %1270, %1268 ], [ %1156, %1271 ], [ %1281, %1279 ], [ %1156, %1282 ], [ %1292, %1287 ]
  store i32 %438, ptr %68, align 1
  store i16 %1017, ptr %401, align 1
  %1295 = load i16, ptr %1161, align 1
  %1296 = zext i16 %1295 to i32
  store i32 %1296, ptr %5, align 1
  %1297 = zext i32 %1252 to i64
  switch i64 %1168, label %1333 [
    i64 0, label %1298
    i64 1, label %1300
    i64 2, label %1302
    i64 3, label %1304
    i64 4, label %1306
    i64 5, label %1308
    i64 6, label %1311
    i64 7, label %1322
  ]

1298:                                             ; preds = %__block_stub_0.23.exit
  %1299 = add i32 %1252, %1164
  br label %Handler_0x1d90.exit.i41

1300:                                             ; preds = %__block_stub_0.23.exit
  %1301 = sub i32 %1252, %1164
  br label %Handler_0x1d90.exit.i41

1302:                                             ; preds = %__block_stub_0.23.exit
  %1303 = and i32 %1252, %1164
  br label %Handler_0x1d90.exit.i41

1304:                                             ; preds = %__block_stub_0.23.exit
  %1305 = or i32 %1252, %1164
  br label %Handler_0x1d90.exit.i41

1306:                                             ; preds = %__block_stub_0.23.exit
  %1307 = xor i32 %1252, %1164
  br label %Handler_0x1d90.exit.i41

1308:                                             ; preds = %__block_stub_0.23.exit
  %1309 = and i32 %1252, 65535
  %1310 = xor i32 %1309, 65535
  br label %Handler_0x1d90.exit.i41

1311:                                             ; preds = %__block_stub_0.23.exit
  %1312 = and i32 %1164, 15
  %1313 = trunc nuw nsw i32 %1312 to i8
  switch i8 %1313, label %1314 [
    i8 0, label %Handler_0x1d90.exit.i41
    i8 1, label %1319
  ]

1314:                                             ; preds = %1311
  %1315 = add nsw i32 %1312, -1
  %1316 = zext nneg i32 %1315 to i64
  %1317 = shl nuw nsw i64 %1297, %1316
  %1318 = trunc i64 %1317 to i32
  br label %1319

1319:                                             ; preds = %1314, %1311
  %1320 = phi i32 [ %1318, %1314 ], [ %1252, %1311 ]
  %1321 = shl i32 %1320, 1
  br label %Handler_0x1d90.exit.i41

1322:                                             ; preds = %__block_stub_0.23.exit
  %1323 = and i32 %1164, 15
  %1324 = trunc nuw nsw i32 %1323 to i8
  switch i8 %1324, label %1327 [
    i8 0, label %Handler_0x1d90.exit.i41
    i8 1, label %1325
  ]

1325:                                             ; preds = %1322
  %1326 = lshr i32 %1252, 1
  br label %Handler_0x1d90.exit.i41

1327:                                             ; preds = %1322
  %1328 = add nsw i32 %1323, -1
  %1329 = zext nneg i32 %1328 to i64
  %1330 = lshr i64 %1297, %1329
  %1331 = lshr i64 %1330, 1
  %1332 = trunc nuw nsw i64 %1331 to i32
  br label %Handler_0x1d90.exit.i41

1333:                                             ; preds = %__block_stub_0.23.exit
  unreachable

Handler_0x1d90.exit.i41:                          ; preds = %1327, %1325, %1322, %1319, %1311, %1308, %1306, %1304, %1302, %1300, %1298
  %1334 = phi i32 [ %1326, %1325 ], [ %1299, %1298 ], [ %1301, %1300 ], [ %1303, %1302 ], [ %1305, %1304 ], [ %1307, %1306 ], [ %1310, %1308 ], [ %1252, %1311 ], [ %1321, %1319 ], [ %1252, %1322 ], [ %1332, %1327 ]
  %1335 = load i64, ptr %61, align 1
  %1336 = load i32, ptr %63, align 1
  %1337 = trunc i32 %1336 to i16
  %1338 = getelementptr inbounds nuw i8, ptr %4, i64 %1335
  store i16 %1337, ptr %1338, align 1
  store i32 0, ptr %67, align 1
  store i32 0, ptr %123, align 1
  store i32 %739, ptr %404, align 1
  store i32 %1023, ptr %124, align 1
  %1339 = zext i32 %1294 to i64
  switch i64 %1119, label %1375 [
    i64 0, label %1340
    i64 1, label %1342
    i64 2, label %1344
    i64 3, label %1346
    i64 4, label %1348
    i64 5, label %1350
    i64 6, label %1353
    i64 7, label %1364
  ]

1340:                                             ; preds = %Handler_0x1d90.exit.i41
  %1341 = add i32 %1294, %1024
  br label %__block_stub_0.8.exit

1342:                                             ; preds = %Handler_0x1d90.exit.i41
  %1343 = sub i32 %1294, %1024
  br label %__block_stub_0.8.exit

1344:                                             ; preds = %Handler_0x1d90.exit.i41
  %1345 = and i32 %1294, %1024
  br label %__block_stub_0.8.exit

1346:                                             ; preds = %Handler_0x1d90.exit.i41
  %1347 = or i32 %1294, %1024
  br label %__block_stub_0.8.exit

1348:                                             ; preds = %Handler_0x1d90.exit.i41
  %1349 = xor i32 %1294, %1024
  br label %__block_stub_0.8.exit

1350:                                             ; preds = %Handler_0x1d90.exit.i41
  %1351 = and i32 %1294, 65535
  %1352 = xor i32 %1351, 65535
  br label %__block_stub_0.8.exit

1353:                                             ; preds = %Handler_0x1d90.exit.i41
  %1354 = and i32 %1024, 15
  %1355 = trunc nuw nsw i32 %1354 to i8
  switch i8 %1355, label %1356 [
    i8 0, label %__block_stub_0.8.exit
    i8 1, label %1361
  ]

1356:                                             ; preds = %1353
  %1357 = add nsw i32 %1354, -1
  %1358 = zext nneg i32 %1357 to i64
  %1359 = shl nuw nsw i64 %1339, %1358
  %1360 = trunc i64 %1359 to i32
  br label %1361

1361:                                             ; preds = %1356, %1353
  %1362 = phi i32 [ %1360, %1356 ], [ %1294, %1353 ]
  %1363 = shl i32 %1362, 1
  br label %__block_stub_0.8.exit

1364:                                             ; preds = %Handler_0x1d90.exit.i41
  %1365 = and i32 %1024, 15
  %1366 = trunc nuw nsw i32 %1365 to i8
  switch i8 %1366, label %1369 [
    i8 0, label %__block_stub_0.8.exit
    i8 1, label %1367
  ]

1367:                                             ; preds = %1364
  %1368 = lshr i32 %1294, 1
  br label %__block_stub_0.8.exit

1369:                                             ; preds = %1364
  %1370 = add nsw i32 %1365, -1
  %1371 = zext nneg i32 %1370 to i64
  %1372 = lshr i64 %1339, %1371
  %1373 = lshr i64 %1372, 1
  %1374 = trunc nuw nsw i64 %1373 to i32
  br label %__block_stub_0.8.exit

1375:                                             ; preds = %Handler_0x1d90.exit.i41
  unreachable

__block_stub_0.8.exit:                            ; preds = %1369, %1367, %1364, %1361, %1353, %1350, %1348, %1346, %1344, %1342, %1340
  %1376 = phi i32 [ %1368, %1367 ], [ %1341, %1340 ], [ %1343, %1342 ], [ %1345, %1344 ], [ %1347, %1346 ], [ %1349, %1348 ], [ %1352, %1350 ], [ %1294, %1353 ], [ %1363, %1361 ], [ %1294, %1364 ], [ %1374, %1369 ]
  store i32 %1376, ptr %129, align 1
  store i8 %1159, ptr %328, align 1
  store i8 %1068, ptr %333, align 1
  store i8 %1071, ptr %403, align 1
  store i16 %1017, ptr %337, align 1
  %1377 = load i16, ptr %1161, align 1
  %1378 = zext i16 %1377 to i32
  store i32 %1378, ptr %5, align 1
  %1379 = zext i32 %1334 to i64
  switch i64 %1168, label %1415 [
    i64 0, label %1380
    i64 1, label %1382
    i64 2, label %1384
    i64 3, label %1386
    i64 4, label %1388
    i64 5, label %1390
    i64 6, label %1393
    i64 7, label %1404
  ]

1380:                                             ; preds = %__block_stub_0.8.exit
  %1381 = add i32 %1334, %1164
  br label %__block_stub_0.7.exit

1382:                                             ; preds = %__block_stub_0.8.exit
  %1383 = sub i32 %1334, %1164
  br label %__block_stub_0.7.exit

1384:                                             ; preds = %__block_stub_0.8.exit
  %1385 = and i32 %1334, %1164
  br label %__block_stub_0.7.exit

1386:                                             ; preds = %__block_stub_0.8.exit
  %1387 = or i32 %1334, %1164
  br label %__block_stub_0.7.exit

1388:                                             ; preds = %__block_stub_0.8.exit
  %1389 = xor i32 %1334, %1164
  br label %__block_stub_0.7.exit

1390:                                             ; preds = %__block_stub_0.8.exit
  %1391 = and i32 %1334, 65535
  %1392 = xor i32 %1391, 65535
  br label %__block_stub_0.7.exit

1393:                                             ; preds = %__block_stub_0.8.exit
  %1394 = and i32 %1164, 15
  %1395 = trunc nuw nsw i32 %1394 to i8
  switch i8 %1395, label %1396 [
    i8 0, label %__block_stub_0.7.exit
    i8 1, label %1401
  ]

1396:                                             ; preds = %1393
  %1397 = add nsw i32 %1394, -1
  %1398 = zext nneg i32 %1397 to i64
  %1399 = shl nuw nsw i64 %1379, %1398
  %1400 = trunc i64 %1399 to i32
  br label %1401

1401:                                             ; preds = %1396, %1393
  %1402 = phi i32 [ %1400, %1396 ], [ %1334, %1393 ]
  %1403 = shl i32 %1402, 1
  br label %__block_stub_0.7.exit

1404:                                             ; preds = %__block_stub_0.8.exit
  %1405 = and i32 %1164, 15
  %1406 = trunc nuw nsw i32 %1405 to i8
  switch i8 %1406, label %1409 [
    i8 0, label %__block_stub_0.7.exit
    i8 1, label %1407
  ]

1407:                                             ; preds = %1404
  %1408 = lshr i32 %1334, 1
  br label %__block_stub_0.7.exit

1409:                                             ; preds = %1404
  %1410 = add nsw i32 %1405, -1
  %1411 = zext nneg i32 %1410 to i64
  %1412 = lshr i64 %1379, %1411
  %1413 = lshr i64 %1412, 1
  %1414 = trunc nuw nsw i64 %1413 to i32
  br label %__block_stub_0.7.exit

1415:                                             ; preds = %__block_stub_0.8.exit
  unreachable

__block_stub_0.7.exit:                            ; preds = %1409, %1407, %1404, %1401, %1393, %1390, %1388, %1386, %1384, %1382, %1380
  %1416 = phi i32 [ %1408, %1407 ], [ %1381, %1380 ], [ %1383, %1382 ], [ %1385, %1384 ], [ %1387, %1386 ], [ %1389, %1388 ], [ %1392, %1390 ], [ %1334, %1393 ], [ %1403, %1401 ], [ %1334, %1404 ], [ %1414, %1409 ]
  store i32 %1416, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %1417 = load i64, ptr %61, align 1
  %1418 = load i32, ptr %63, align 1
  %1419 = trunc i32 %1418 to i16
  %1420 = getelementptr inbounds nuw i8, ptr %4, i64 %1417
  store i16 %1419, ptr %1420, align 1
  store i16 12, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99656 to ptr), align 2
  store i16 3, ptr inttoptr (i64 99660 to ptr), align 2
  store i16 99, ptr inttoptr (i64 99664 to ptr), align 2
  %1421 = load i16, ptr %1161, align 1
  %1422 = zext i16 %1421 to i32
  store i32 %1422, ptr %5, align 1
  %1423 = zext i32 %1416 to i64
  switch i64 %1168, label %1459 [
    i64 0, label %1424
    i64 1, label %1426
    i64 2, label %1428
    i64 3, label %1430
    i64 4, label %1432
    i64 5, label %1434
    i64 6, label %1437
    i64 7, label %1448
  ]

1424:                                             ; preds = %__block_stub_0.7.exit
  %1425 = add i32 %1416, %1164
  br label %Handler_0x1d90.exit.i48

1426:                                             ; preds = %__block_stub_0.7.exit
  %1427 = sub i32 %1416, %1164
  br label %Handler_0x1d90.exit.i48

1428:                                             ; preds = %__block_stub_0.7.exit
  %1429 = and i32 %1416, %1164
  br label %Handler_0x1d90.exit.i48

1430:                                             ; preds = %__block_stub_0.7.exit
  %1431 = or i32 %1416, %1164
  br label %Handler_0x1d90.exit.i48

1432:                                             ; preds = %__block_stub_0.7.exit
  %1433 = xor i32 %1416, %1164
  br label %Handler_0x1d90.exit.i48

1434:                                             ; preds = %__block_stub_0.7.exit
  %1435 = and i32 %1416, 65535
  %1436 = xor i32 %1435, 65535
  br label %Handler_0x1d90.exit.i48

1437:                                             ; preds = %__block_stub_0.7.exit
  %1438 = and i32 %1164, 15
  %1439 = trunc nuw nsw i32 %1438 to i8
  switch i8 %1439, label %1440 [
    i8 0, label %Handler_0x1d90.exit.i48
    i8 1, label %1445
  ]

1440:                                             ; preds = %1437
  %1441 = add nsw i32 %1438, -1
  %1442 = zext nneg i32 %1441 to i64
  %1443 = shl nuw nsw i64 %1423, %1442
  %1444 = trunc i64 %1443 to i32
  br label %1445

1445:                                             ; preds = %1440, %1437
  %1446 = phi i32 [ %1444, %1440 ], [ %1416, %1437 ]
  %1447 = shl i32 %1446, 1
  br label %Handler_0x1d90.exit.i48

1448:                                             ; preds = %__block_stub_0.7.exit
  %1449 = and i32 %1164, 15
  %1450 = trunc nuw nsw i32 %1449 to i8
  switch i8 %1450, label %1453 [
    i8 0, label %Handler_0x1d90.exit.i48
    i8 1, label %1451
  ]

1451:                                             ; preds = %1448
  %1452 = lshr i32 %1416, 1
  br label %Handler_0x1d90.exit.i48

1453:                                             ; preds = %1448
  %1454 = add nsw i32 %1449, -1
  %1455 = zext nneg i32 %1454 to i64
  %1456 = lshr i64 %1423, %1455
  %1457 = lshr i64 %1456, 1
  %1458 = trunc nuw nsw i64 %1457 to i32
  br label %Handler_0x1d90.exit.i48

1459:                                             ; preds = %__block_stub_0.7.exit
  unreachable

Handler_0x1d90.exit.i48:                          ; preds = %1453, %1451, %1448, %1445, %1437, %1434, %1432, %1430, %1428, %1426, %1424
  %1460 = phi i32 [ %1452, %1451 ], [ %1425, %1424 ], [ %1427, %1426 ], [ %1429, %1428 ], [ %1431, %1430 ], [ %1433, %1432 ], [ %1436, %1434 ], [ %1416, %1437 ], [ %1447, %1445 ], [ %1416, %1448 ], [ %1458, %1453 ]
  %1461 = load i64, ptr %61, align 1
  %1462 = load i32, ptr %63, align 1
  %1463 = trunc i32 %1462 to i16
  %1464 = getelementptr inbounds nuw i8, ptr %4, i64 %1461
  store i16 %1463, ptr %1464, align 1
  %1465 = zext i32 %1376 to i64
  switch i64 %1027, label %1501 [
    i64 0, label %1466
    i64 1, label %1468
    i64 2, label %1470
    i64 3, label %1472
    i64 4, label %1474
    i64 5, label %1476
    i64 6, label %1479
    i64 7, label %1490
  ]

1466:                                             ; preds = %Handler_0x1d90.exit.i48
  %1467 = add i32 %1376, %1024
  br label %__block_stub_0.6.exit

1468:                                             ; preds = %Handler_0x1d90.exit.i48
  %1469 = sub i32 %1376, %1024
  br label %__block_stub_0.6.exit

1470:                                             ; preds = %Handler_0x1d90.exit.i48
  %1471 = and i32 %1376, %1024
  br label %__block_stub_0.6.exit

1472:                                             ; preds = %Handler_0x1d90.exit.i48
  %1473 = or i32 %1376, %1024
  br label %__block_stub_0.6.exit

1474:                                             ; preds = %Handler_0x1d90.exit.i48
  %1475 = xor i32 %1376, %1024
  br label %__block_stub_0.6.exit

1476:                                             ; preds = %Handler_0x1d90.exit.i48
  %1477 = and i32 %1376, 65535
  %1478 = xor i32 %1477, 65535
  br label %__block_stub_0.6.exit

1479:                                             ; preds = %Handler_0x1d90.exit.i48
  %1480 = and i32 %1024, 15
  %1481 = trunc nuw nsw i32 %1480 to i8
  switch i8 %1481, label %1482 [
    i8 0, label %__block_stub_0.6.exit
    i8 1, label %1487
  ]

1482:                                             ; preds = %1479
  %1483 = add nsw i32 %1480, -1
  %1484 = zext nneg i32 %1483 to i64
  %1485 = shl nuw nsw i64 %1465, %1484
  %1486 = trunc i64 %1485 to i32
  br label %1487

1487:                                             ; preds = %1482, %1479
  %1488 = phi i32 [ %1486, %1482 ], [ %1376, %1479 ]
  %1489 = shl i32 %1488, 1
  br label %__block_stub_0.6.exit

1490:                                             ; preds = %Handler_0x1d90.exit.i48
  %1491 = and i32 %1024, 15
  %1492 = trunc nuw nsw i32 %1491 to i8
  switch i8 %1492, label %1495 [
    i8 0, label %__block_stub_0.6.exit
    i8 1, label %1493
  ]

1493:                                             ; preds = %1490
  %1494 = lshr i32 %1376, 1
  br label %__block_stub_0.6.exit

1495:                                             ; preds = %1490
  %1496 = add nsw i32 %1491, -1
  %1497 = zext nneg i32 %1496 to i64
  %1498 = lshr i64 %1465, %1497
  %1499 = lshr i64 %1498, 1
  %1500 = trunc nuw nsw i64 %1499 to i32
  br label %__block_stub_0.6.exit

1501:                                             ; preds = %Handler_0x1d90.exit.i48
  unreachable

__block_stub_0.6.exit:                            ; preds = %1495, %1493, %1490, %1487, %1479, %1476, %1474, %1472, %1470, %1468, %1466
  %1502 = phi i32 [ %1494, %1493 ], [ %1467, %1466 ], [ %1469, %1468 ], [ %1471, %1470 ], [ %1473, %1472 ], [ %1475, %1474 ], [ %1478, %1476 ], [ %1376, %1479 ], [ %1489, %1487 ], [ %1376, %1490 ], [ %1500, %1495 ]
  store i16 %1017, ptr %401, align 1
  %1503 = load i16, ptr %1161, align 1
  %1504 = zext i16 %1503 to i32
  store i32 %1504, ptr %5, align 1
  %1505 = zext i32 %1460 to i64
  switch i64 %1168, label %1541 [
    i64 0, label %1506
    i64 1, label %1508
    i64 2, label %1510
    i64 3, label %1512
    i64 4, label %1514
    i64 5, label %1516
    i64 6, label %1519
    i64 7, label %1530
  ]

1506:                                             ; preds = %__block_stub_0.6.exit
  %1507 = add i32 %1460, %1164
  br label %Handler_0x1d90.exit.i52

1508:                                             ; preds = %__block_stub_0.6.exit
  %1509 = sub i32 %1460, %1164
  br label %Handler_0x1d90.exit.i52

1510:                                             ; preds = %__block_stub_0.6.exit
  %1511 = and i32 %1460, %1164
  br label %Handler_0x1d90.exit.i52

1512:                                             ; preds = %__block_stub_0.6.exit
  %1513 = or i32 %1460, %1164
  br label %Handler_0x1d90.exit.i52

1514:                                             ; preds = %__block_stub_0.6.exit
  %1515 = xor i32 %1460, %1164
  br label %Handler_0x1d90.exit.i52

1516:                                             ; preds = %__block_stub_0.6.exit
  %1517 = and i32 %1460, 65535
  %1518 = xor i32 %1517, 65535
  br label %Handler_0x1d90.exit.i52

1519:                                             ; preds = %__block_stub_0.6.exit
  %1520 = and i32 %1164, 15
  %1521 = trunc nuw nsw i32 %1520 to i8
  switch i8 %1521, label %1522 [
    i8 0, label %Handler_0x1d90.exit.i52
    i8 1, label %1527
  ]

1522:                                             ; preds = %1519
  %1523 = add nsw i32 %1520, -1
  %1524 = zext nneg i32 %1523 to i64
  %1525 = shl nuw nsw i64 %1505, %1524
  %1526 = trunc i64 %1525 to i32
  br label %1527

1527:                                             ; preds = %1522, %1519
  %1528 = phi i32 [ %1526, %1522 ], [ %1460, %1519 ]
  %1529 = shl i32 %1528, 1
  br label %Handler_0x1d90.exit.i52

1530:                                             ; preds = %__block_stub_0.6.exit
  %1531 = and i32 %1164, 15
  %1532 = trunc nuw nsw i32 %1531 to i8
  switch i8 %1532, label %1535 [
    i8 0, label %Handler_0x1d90.exit.i52
    i8 1, label %1533
  ]

1533:                                             ; preds = %1530
  %1534 = lshr i32 %1460, 1
  br label %Handler_0x1d90.exit.i52

1535:                                             ; preds = %1530
  %1536 = add nsw i32 %1531, -1
  %1537 = zext nneg i32 %1536 to i64
  %1538 = lshr i64 %1505, %1537
  %1539 = lshr i64 %1538, 1
  %1540 = trunc nuw nsw i64 %1539 to i32
  br label %Handler_0x1d90.exit.i52

1541:                                             ; preds = %__block_stub_0.6.exit
  unreachable

Handler_0x1d90.exit.i52:                          ; preds = %1535, %1533, %1530, %1527, %1519, %1516, %1514, %1512, %1510, %1508, %1506
  %1542 = phi i32 [ %1534, %1533 ], [ %1507, %1506 ], [ %1509, %1508 ], [ %1511, %1510 ], [ %1513, %1512 ], [ %1515, %1514 ], [ %1518, %1516 ], [ %1460, %1519 ], [ %1529, %1527 ], [ %1460, %1530 ], [ %1540, %1535 ]
  %1543 = load i64, ptr %61, align 1
  %1544 = load i32, ptr %63, align 1
  %1545 = trunc i32 %1544 to i16
  %1546 = getelementptr inbounds nuw i8, ptr %4, i64 %1543
  store i16 %1545, ptr %1546, align 1
  store i32 0, ptr %67, align 1
  store i32 %1016, ptr %122, align 1
  store i32 0, ptr %123, align 1
  store i32 %739, ptr %404, align 1
  store i32 %1023, ptr %124, align 1
  %1547 = zext i32 %1502 to i64
  switch i64 %1119, label %1583 [
    i64 0, label %1548
    i64 1, label %1550
    i64 2, label %1552
    i64 3, label %1554
    i64 4, label %1556
    i64 5, label %1558
    i64 6, label %1561
    i64 7, label %1572
  ]

1548:                                             ; preds = %Handler_0x1d90.exit.i52
  %1549 = add i32 %1502, %1024
  br label %__block_stub_0.5.exit

1550:                                             ; preds = %Handler_0x1d90.exit.i52
  %1551 = sub i32 %1502, %1024
  br label %__block_stub_0.5.exit

1552:                                             ; preds = %Handler_0x1d90.exit.i52
  %1553 = and i32 %1502, %1024
  br label %__block_stub_0.5.exit

1554:                                             ; preds = %Handler_0x1d90.exit.i52
  %1555 = or i32 %1502, %1024
  br label %__block_stub_0.5.exit

1556:                                             ; preds = %Handler_0x1d90.exit.i52
  %1557 = xor i32 %1502, %1024
  br label %__block_stub_0.5.exit

1558:                                             ; preds = %Handler_0x1d90.exit.i52
  %1559 = and i32 %1502, 65535
  %1560 = xor i32 %1559, 65535
  br label %__block_stub_0.5.exit

1561:                                             ; preds = %Handler_0x1d90.exit.i52
  %1562 = and i32 %1024, 15
  %1563 = trunc nuw nsw i32 %1562 to i8
  switch i8 %1563, label %1564 [
    i8 0, label %__block_stub_0.5.exit
    i8 1, label %1569
  ]

1564:                                             ; preds = %1561
  %1565 = add nsw i32 %1562, -1
  %1566 = zext nneg i32 %1565 to i64
  %1567 = shl nuw nsw i64 %1547, %1566
  %1568 = trunc i64 %1567 to i32
  br label %1569

1569:                                             ; preds = %1564, %1561
  %1570 = phi i32 [ %1568, %1564 ], [ %1502, %1561 ]
  %1571 = shl i32 %1570, 1
  br label %__block_stub_0.5.exit

1572:                                             ; preds = %Handler_0x1d90.exit.i52
  %1573 = and i32 %1024, 15
  %1574 = trunc nuw nsw i32 %1573 to i8
  switch i8 %1574, label %1577 [
    i8 0, label %__block_stub_0.5.exit
    i8 1, label %1575
  ]

1575:                                             ; preds = %1572
  %1576 = lshr i32 %1502, 1
  br label %__block_stub_0.5.exit

1577:                                             ; preds = %1572
  %1578 = add nsw i32 %1573, -1
  %1579 = zext nneg i32 %1578 to i64
  %1580 = lshr i64 %1547, %1579
  %1581 = lshr i64 %1580, 1
  %1582 = trunc nuw nsw i64 %1581 to i32
  br label %__block_stub_0.5.exit

1583:                                             ; preds = %Handler_0x1d90.exit.i52
  unreachable

__block_stub_0.5.exit:                            ; preds = %1577, %1575, %1572, %1569, %1561, %1558, %1556, %1554, %1552, %1550, %1548
  %1584 = phi i32 [ %1576, %1575 ], [ %1549, %1548 ], [ %1551, %1550 ], [ %1553, %1552 ], [ %1555, %1554 ], [ %1557, %1556 ], [ %1560, %1558 ], [ %1502, %1561 ], [ %1571, %1569 ], [ %1502, %1572 ], [ %1582, %1577 ]
  store i32 %1584, ptr %129, align 1
  store i8 %1159, ptr %328, align 1
  store i8 %1068, ptr %333, align 1
  store i8 %1071, ptr %403, align 1
  store i32 %438, ptr %68, align 1
  store i16 %1017, ptr %337, align 1
  %1585 = load i16, ptr %1161, align 1
  %1586 = zext i16 %1585 to i32
  store i32 %1586, ptr %5, align 1
  store i32 2, ptr %6, align 1
  %1587 = zext i32 %1542 to i64
  switch i64 %1168, label %1623 [
    i64 0, label %1588
    i64 1, label %1590
    i64 2, label %1592
    i64 3, label %1594
    i64 4, label %1596
    i64 5, label %1598
    i64 6, label %1601
    i64 7, label %1612
  ]

1588:                                             ; preds = %__block_stub_0.5.exit
  %1589 = add i32 %1542, %1164
  br label %Handler_0x1d90.exit.i56

1590:                                             ; preds = %__block_stub_0.5.exit
  %1591 = sub i32 %1542, %1164
  br label %Handler_0x1d90.exit.i56

1592:                                             ; preds = %__block_stub_0.5.exit
  %1593 = and i32 %1542, %1164
  br label %Handler_0x1d90.exit.i56

1594:                                             ; preds = %__block_stub_0.5.exit
  %1595 = or i32 %1542, %1164
  br label %Handler_0x1d90.exit.i56

1596:                                             ; preds = %__block_stub_0.5.exit
  %1597 = xor i32 %1542, %1164
  br label %Handler_0x1d90.exit.i56

1598:                                             ; preds = %__block_stub_0.5.exit
  %1599 = and i32 %1542, 65535
  %1600 = xor i32 %1599, 65535
  br label %Handler_0x1d90.exit.i56

1601:                                             ; preds = %__block_stub_0.5.exit
  %1602 = and i32 %1164, 15
  %1603 = trunc nuw nsw i32 %1602 to i8
  switch i8 %1603, label %1604 [
    i8 0, label %Handler_0x1d90.exit.i56
    i8 1, label %1609
  ]

1604:                                             ; preds = %1601
  %1605 = add nsw i32 %1602, -1
  %1606 = zext nneg i32 %1605 to i64
  %1607 = shl nuw nsw i64 %1587, %1606
  %1608 = trunc i64 %1607 to i32
  br label %1609

1609:                                             ; preds = %1604, %1601
  %1610 = phi i32 [ %1608, %1604 ], [ %1542, %1601 ]
  %1611 = shl i32 %1610, 1
  br label %Handler_0x1d90.exit.i56

1612:                                             ; preds = %__block_stub_0.5.exit
  %1613 = and i32 %1164, 15
  %1614 = trunc nuw nsw i32 %1613 to i8
  switch i8 %1614, label %1617 [
    i8 0, label %Handler_0x1d90.exit.i56
    i8 1, label %1615
  ]

1615:                                             ; preds = %1612
  %1616 = lshr i32 %1542, 1
  br label %Handler_0x1d90.exit.i56

1617:                                             ; preds = %1612
  %1618 = add nsw i32 %1613, -1
  %1619 = zext nneg i32 %1618 to i64
  %1620 = lshr i64 %1587, %1619
  %1621 = lshr i64 %1620, 1
  %1622 = trunc nuw nsw i64 %1621 to i32
  br label %Handler_0x1d90.exit.i56

1623:                                             ; preds = %__block_stub_0.5.exit
  unreachable

Handler_0x1d90.exit.i56:                          ; preds = %1617, %1615, %1612, %1609, %1601, %1598, %1596, %1594, %1592, %1590, %1588
  %1624 = phi i32 [ %1616, %1615 ], [ %1589, %1588 ], [ %1591, %1590 ], [ %1593, %1592 ], [ %1595, %1594 ], [ %1597, %1596 ], [ %1600, %1598 ], [ %1542, %1601 ], [ %1611, %1609 ], [ %1542, %1612 ], [ %1622, %1617 ]
  store i32 %1624, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %1625 = load i64, ptr %61, align 1
  %1626 = load i32, ptr %63, align 1
  %1627 = trunc i32 %1626 to i16
  %1628 = getelementptr inbounds nuw i8, ptr %4, i64 %1625
  store i16 %1627, ptr %1628, align 1
  %1629 = load i64, ptr %384, align 1
  %1630 = getelementptr inbounds nuw i8, ptr %4, i64 %1629
  %1631 = load i16, ptr %1630, align 1
  %1632 = zext i16 %1631 to i32
  store i32 %1632, ptr %385, align 1
  %1633 = load i32, ptr %389, align 1
  %1634 = zext i32 %1633 to i64
  %1635 = add nuw nsw i64 %1634, 2
  %1636 = load i32, ptr %390, align 1
  %1637 = zext i32 %1636 to i64
  %1638 = icmp samesign ugt i64 %1635, %1637
  br i1 %1638, label %inst_0x1dba.i1.i, label %Handler_0x1d90.exit2.i

inst_0x1dba.i1.i:                                 ; preds = %Handler_0x1d90.exit.i56
  tail call void @exit(i32 1) #5
  unreachable

Handler_0x1d90.exit2.i:                           ; preds = %Handler_0x1d90.exit.i56
  %1639 = load i32, ptr %406, align 1
  %1640 = zext i32 %1639 to i64
  %1641 = load i64, ptr %407, align 1
  %1642 = getelementptr i8, ptr %4, i64 %1641
  %1643 = getelementptr i8, ptr %1642, i64 %1640
  %1644 = load i8, ptr %1643, align 1
  %1645 = zext i8 %1644 to i32
  store i32 %1645, ptr %177, align 1
  switch i64 %1168, label %1681 [
    i64 0, label %1646
    i64 1, label %1648
    i64 2, label %1650
    i64 3, label %1652
    i64 4, label %1654
    i64 5, label %1656
    i64 6, label %1659
    i64 7, label %1670
  ]

1646:                                             ; preds = %Handler_0x1d90.exit2.i
  %1647 = add i32 %860, %778
  br label %Handler_0x1a30.exit3.i

1648:                                             ; preds = %Handler_0x1d90.exit2.i
  %1649 = sub i32 %778, %860
  br label %Handler_0x1a30.exit3.i

1650:                                             ; preds = %Handler_0x1d90.exit2.i
  %1651 = and i32 %860, %778
  br label %Handler_0x1a30.exit3.i

1652:                                             ; preds = %Handler_0x1d90.exit2.i
  %1653 = or i32 %860, %778
  br label %Handler_0x1a30.exit3.i

1654:                                             ; preds = %Handler_0x1d90.exit2.i
  %1655 = xor i32 %860, %778
  br label %Handler_0x1a30.exit3.i

1656:                                             ; preds = %Handler_0x1d90.exit2.i
  %1657 = and i32 %778, 65535
  %1658 = xor i32 %1657, 65535
  br label %Handler_0x1a30.exit3.i

1659:                                             ; preds = %Handler_0x1d90.exit2.i
  %1660 = and i32 %860, 15
  %1661 = trunc nuw nsw i32 %1660 to i8
  switch i8 %1661, label %1662 [
    i8 0, label %Handler_0x1a30.exit3.i
    i8 1, label %1667
  ]

1662:                                             ; preds = %1659
  %1663 = add nsw i32 %1660, -1
  %1664 = zext nneg i32 %1663 to i64
  %1665 = shl nuw nsw i64 %786, %1664
  %1666 = trunc i64 %1665 to i32
  br label %1667

1667:                                             ; preds = %1662, %1659
  %1668 = phi i32 [ %1666, %1662 ], [ %778, %1659 ]
  %1669 = shl i32 %1668, 1
  br label %Handler_0x1a30.exit3.i

1670:                                             ; preds = %Handler_0x1d90.exit2.i
  %1671 = and i32 %860, 15
  %1672 = trunc nuw nsw i32 %1671 to i8
  switch i8 %1672, label %1675 [
    i8 0, label %Handler_0x1a30.exit3.i
    i8 1, label %1673
  ]

1673:                                             ; preds = %1670
  %1674 = lshr i32 %778, 1
  br label %Handler_0x1a30.exit3.i

1675:                                             ; preds = %1670
  %1676 = add nsw i32 %1671, -1
  %1677 = zext nneg i32 %1676 to i64
  %1678 = lshr i64 %786, %1677
  %1679 = lshr i64 %1678, 1
  %1680 = trunc nuw nsw i64 %1679 to i32
  br label %Handler_0x1a30.exit3.i

1681:                                             ; preds = %Handler_0x1d90.exit2.i
  unreachable

Handler_0x1a30.exit3.i:                           ; preds = %1675, %1673, %1670, %1667, %1659, %1656, %1654, %1652, %1650, %1648, %1646
  %1682 = phi i32 [ %1674, %1673 ], [ %1647, %1646 ], [ %1649, %1648 ], [ %1651, %1650 ], [ %1653, %1652 ], [ %1655, %1654 ], [ %1658, %1656 ], [ %778, %1659 ], [ %1669, %1667 ], [ %778, %1670 ], [ %1680, %1675 ]
  %1683 = load i32, ptr %229, align 1
  %1684 = zext i32 %1683 to i64
  %1685 = getelementptr i8, ptr %1642, i64 %1684
  %1686 = load i8, ptr %1685, align 1
  %1687 = zext i8 %1686 to i32
  store i32 %1687, ptr %229, align 1
  %1688 = zext i32 %1682 to i64
  switch i64 %1027, label %1724 [
    i64 0, label %1689
    i64 1, label %1691
    i64 2, label %1693
    i64 3, label %1695
    i64 4, label %1697
    i64 5, label %1699
    i64 6, label %1702
    i64 7, label %1713
  ]

1689:                                             ; preds = %Handler_0x1a30.exit3.i
  %1690 = add i32 %1682, %860
  br label %Handler_0x1a30.exit4.i57

1691:                                             ; preds = %Handler_0x1a30.exit3.i
  %1692 = sub i32 %1682, %860
  br label %Handler_0x1a30.exit4.i57

1693:                                             ; preds = %Handler_0x1a30.exit3.i
  %1694 = and i32 %1682, %860
  br label %Handler_0x1a30.exit4.i57

1695:                                             ; preds = %Handler_0x1a30.exit3.i
  %1696 = or i32 %1682, %860
  br label %Handler_0x1a30.exit4.i57

1697:                                             ; preds = %Handler_0x1a30.exit3.i
  %1698 = xor i32 %1682, %860
  br label %Handler_0x1a30.exit4.i57

1699:                                             ; preds = %Handler_0x1a30.exit3.i
  %1700 = and i32 %1682, 65535
  %1701 = xor i32 %1700, 65535
  br label %Handler_0x1a30.exit4.i57

1702:                                             ; preds = %Handler_0x1a30.exit3.i
  %1703 = and i32 %860, 15
  %1704 = trunc nuw nsw i32 %1703 to i8
  switch i8 %1704, label %1705 [
    i8 0, label %Handler_0x1a30.exit4.i57
    i8 1, label %1710
  ]

1705:                                             ; preds = %1702
  %1706 = add nsw i32 %1703, -1
  %1707 = zext nneg i32 %1706 to i64
  %1708 = shl nuw nsw i64 %1688, %1707
  %1709 = trunc i64 %1708 to i32
  br label %1710

1710:                                             ; preds = %1705, %1702
  %1711 = phi i32 [ %1709, %1705 ], [ %1682, %1702 ]
  %1712 = shl i32 %1711, 1
  br label %Handler_0x1a30.exit4.i57

1713:                                             ; preds = %Handler_0x1a30.exit3.i
  %1714 = and i32 %860, 15
  %1715 = trunc nuw nsw i32 %1714 to i8
  switch i8 %1715, label %1718 [
    i8 0, label %Handler_0x1a30.exit4.i57
    i8 1, label %1716
  ]

1716:                                             ; preds = %1713
  %1717 = lshr i32 %1682, 1
  br label %Handler_0x1a30.exit4.i57

1718:                                             ; preds = %1713
  %1719 = add nsw i32 %1714, -1
  %1720 = zext nneg i32 %1719 to i64
  %1721 = lshr i64 %1688, %1720
  %1722 = lshr i64 %1721, 1
  %1723 = trunc nuw nsw i64 %1722 to i32
  br label %Handler_0x1a30.exit4.i57

1724:                                             ; preds = %Handler_0x1a30.exit3.i
  unreachable

Handler_0x1a30.exit4.i57:                         ; preds = %1718, %1716, %1713, %1710, %1702, %1699, %1697, %1695, %1693, %1691, %1689
  %1725 = phi i32 [ %1717, %1716 ], [ %1690, %1689 ], [ %1692, %1691 ], [ %1694, %1693 ], [ %1696, %1695 ], [ %1698, %1697 ], [ %1701, %1699 ], [ %1682, %1702 ], [ %1712, %1710 ], [ %1682, %1713 ], [ %1723, %1718 ]
  store i32 %1725, ptr %228, align 1
  %1726 = zext i32 %1584 to i64
  %1727 = load i64, ptr %280, align 1
  %1728 = add i64 %1727, -6368
  %1729 = tail call i64 @llvm.fshl.i64(i64 %1728, i64 %1728, i64 60)
  switch i64 %1729, label %1765 [
    i64 0, label %1730
    i64 1, label %1732
    i64 2, label %1734
    i64 3, label %1736
    i64 4, label %1738
    i64 5, label %1740
    i64 6, label %1743
    i64 7, label %1754
  ]

1730:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1731 = add i32 %1725, %1584
  br label %Handler_0x1a30.exit5.i58

1732:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1733 = sub i32 %1584, %1725
  br label %Handler_0x1a30.exit5.i58

1734:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1735 = and i32 %1725, %1584
  br label %Handler_0x1a30.exit5.i58

1736:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1737 = or i32 %1725, %1584
  br label %Handler_0x1a30.exit5.i58

1738:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1739 = xor i32 %1725, %1584
  br label %Handler_0x1a30.exit5.i58

1740:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1741 = and i32 %1584, 65535
  %1742 = xor i32 %1741, 65535
  br label %Handler_0x1a30.exit5.i58

1743:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1744 = and i32 %1725, 15
  %1745 = trunc nuw nsw i32 %1744 to i8
  switch i8 %1745, label %1746 [
    i8 0, label %Handler_0x1a30.exit5.i58
    i8 1, label %1751
  ]

1746:                                             ; preds = %1743
  %1747 = add nsw i32 %1744, -1
  %1748 = zext nneg i32 %1747 to i64
  %1749 = shl nuw nsw i64 %1726, %1748
  %1750 = trunc i64 %1749 to i32
  br label %1751

1751:                                             ; preds = %1746, %1743
  %1752 = phi i32 [ %1750, %1746 ], [ %1584, %1743 ]
  %1753 = shl i32 %1752, 1
  br label %Handler_0x1a30.exit5.i58

1754:                                             ; preds = %Handler_0x1a30.exit4.i57
  %1755 = and i32 %1725, 15
  %1756 = trunc nuw nsw i32 %1755 to i8
  switch i8 %1756, label %1759 [
    i8 0, label %Handler_0x1a30.exit5.i58
    i8 1, label %1757
  ]

1757:                                             ; preds = %1754
  %1758 = lshr i32 %1584, 1
  br label %Handler_0x1a30.exit5.i58

1759:                                             ; preds = %1754
  %1760 = add nsw i32 %1755, -1
  %1761 = zext nneg i32 %1760 to i64
  %1762 = lshr i64 %1726, %1761
  %1763 = lshr i64 %1762, 1
  %1764 = trunc nuw nsw i64 %1763 to i32
  br label %Handler_0x1a30.exit5.i58

1765:                                             ; preds = %Handler_0x1a30.exit4.i57
  unreachable

Handler_0x1a30.exit5.i58:                         ; preds = %1759, %1757, %1754, %1751, %1743, %1740, %1738, %1736, %1734, %1732, %1730
  %1766 = phi i32 [ %1758, %1757 ], [ %1731, %1730 ], [ %1733, %1732 ], [ %1735, %1734 ], [ %1737, %1736 ], [ %1739, %1738 ], [ %1742, %1740 ], [ %1584, %1743 ], [ %1753, %1751 ], [ %1584, %1754 ], [ %1764, %1759 ]
  store i32 %1766, ptr %129, align 1
  store i32 2, ptr %187, align 1
  switch i64 %1168, label %1802 [
    i64 0, label %1767
    i64 1, label %1769
    i64 2, label %1771
    i64 3, label %1773
    i64 4, label %1775
    i64 5, label %1777
    i64 6, label %1780
    i64 7, label %1791
  ]

1767:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1768 = add i32 %860, %778
  br label %__block_stub_0.21.exit

1769:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1770 = sub i32 %778, %860
  br label %__block_stub_0.21.exit

1771:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1772 = and i32 %860, %778
  br label %__block_stub_0.21.exit

1773:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1774 = or i32 %860, %778
  br label %__block_stub_0.21.exit

1775:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1776 = xor i32 %860, %778
  br label %__block_stub_0.21.exit

1777:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1778 = and i32 %778, 65535
  %1779 = xor i32 %1778, 65535
  br label %__block_stub_0.21.exit

1780:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1781 = and i32 %860, 15
  %1782 = trunc nuw nsw i32 %1781 to i8
  switch i8 %1782, label %1783 [
    i8 0, label %__block_stub_0.21.exit
    i8 1, label %1788
  ]

1783:                                             ; preds = %1780
  %1784 = add nsw i32 %1781, -1
  %1785 = zext nneg i32 %1784 to i64
  %1786 = shl nuw nsw i64 %786, %1785
  %1787 = trunc i64 %1786 to i32
  br label %1788

1788:                                             ; preds = %1783, %1780
  %1789 = phi i32 [ %1787, %1783 ], [ %778, %1780 ]
  %1790 = shl i32 %1789, 1
  br label %__block_stub_0.21.exit

1791:                                             ; preds = %Handler_0x1a30.exit5.i58
  %1792 = and i32 %860, 15
  %1793 = trunc nuw nsw i32 %1792 to i8
  switch i8 %1793, label %1796 [
    i8 0, label %__block_stub_0.21.exit
    i8 1, label %1794
  ]

1794:                                             ; preds = %1791
  %1795 = lshr i32 %778, 1
  br label %__block_stub_0.21.exit

1796:                                             ; preds = %1791
  %1797 = add nsw i32 %1792, -1
  %1798 = zext nneg i32 %1797 to i64
  %1799 = lshr i64 %786, %1798
  %1800 = lshr i64 %1799, 1
  %1801 = trunc nuw nsw i64 %1800 to i32
  br label %__block_stub_0.21.exit

1802:                                             ; preds = %Handler_0x1a30.exit5.i58
  unreachable

__block_stub_0.21.exit:                           ; preds = %1796, %1794, %1791, %1788, %1780, %1777, %1775, %1773, %1771, %1769, %1767
  %1803 = phi i32 [ %1795, %1794 ], [ %1768, %1767 ], [ %1770, %1769 ], [ %1772, %1771 ], [ %1774, %1773 ], [ %1776, %1775 ], [ %1779, %1777 ], [ %778, %1780 ], [ %1790, %1788 ], [ %778, %1791 ], [ %1801, %1796 ]
  store i32 %1803, ptr %386, align 1
  store i32 %545, ptr %388, align 1
  %1804 = load i64, ptr %397, align 1
  %1805 = load i32, ptr %398, align 1
  %1806 = trunc i32 %1805 to i16
  %1807 = getelementptr inbounds nuw i8, ptr %4, i64 %1804
  store i16 %1806, ptr %1807, align 1
  store i16 %1017, ptr %401, align 1
  store i16 12, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 12, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99656 to ptr), align 2
  store i16 1, ptr inttoptr (i64 99660 to ptr), align 2
  store i16 106, ptr inttoptr (i64 99664 to ptr), align 2
  %1808 = load i16, ptr %1161, align 1
  %1809 = zext i16 %1808 to i32
  store i32 %1809, ptr %5, align 1
  store i32 1, ptr %6, align 1
  %1810 = zext i32 %1624 to i64
  switch i64 %1168, label %1833 [
    i64 0, label %1834
    i64 1, label %1846
    i64 2, label %1858
    i64 3, label %1870
    i64 4, label %1882
    i64 5, label %1894
    i64 6, label %1811
    i64 7, label %1822
  ]

1811:                                             ; preds = %__block_stub_0.21.exit
  %1812 = and i32 %1164, 15
  %1813 = trunc nuw nsw i32 %1812 to i8
  switch i8 %1813, label %1814 [
    i8 0, label %1908
    i8 1, label %1819
  ]

1814:                                             ; preds = %1811
  %1815 = add nsw i32 %1812, -1
  %1816 = zext nneg i32 %1815 to i64
  %1817 = shl nuw nsw i64 %1810, %1816
  %1818 = trunc i64 %1817 to i32
  br label %1819

1819:                                             ; preds = %1814, %1811
  %1820 = phi i32 [ %1818, %1814 ], [ %1624, %1811 ]
  %1821 = shl i32 %1820, 1
  br label %1908

1822:                                             ; preds = %__block_stub_0.21.exit
  %1823 = and i32 %1164, 15
  %1824 = trunc nuw nsw i32 %1823 to i8
  switch i8 %1824, label %1827 [
    i8 0, label %1929
    i8 1, label %1825
  ]

1825:                                             ; preds = %1822
  %1826 = lshr i32 %1624, 1
  br label %1929

1827:                                             ; preds = %1822
  %1828 = add nsw i32 %1823, -1
  %1829 = zext nneg i32 %1828 to i64
  %1830 = lshr i64 %1810, %1829
  %1831 = lshr i64 %1830, 1
  %1832 = trunc nuw nsw i64 %1831 to i32
  br label %1929

1833:                                             ; preds = %__block_stub_0.21.exit
  unreachable

1834:                                             ; preds = %__block_stub_0.21.exit
  %1835 = add i32 %1624, %1164
  store i32 %1835, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %1836 = load i64, ptr %61, align 1
  %1837 = load i32, ptr %63, align 1
  %1838 = trunc i32 %1837 to i16
  %1839 = getelementptr inbounds nuw i8, ptr %4, i64 %1836
  store i16 %1838, ptr %1839, align 1
  %1840 = load i16, ptr %1630, align 1
  %1841 = zext i16 %1840 to i32
  store i32 %1841, ptr %385, align 1
  %1842 = load i8, ptr %1643, align 1
  %1843 = zext i8 %1842 to i32
  store i32 %1843, ptr %177, align 1
  %1844 = zext i32 %1803 to i64
  %1845 = add i32 %1803, %860
  br label %Handler_0x1a30.exit3.i64

1846:                                             ; preds = %__block_stub_0.21.exit
  %1847 = sub i32 %1624, %1164
  store i32 %1847, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %1848 = load i64, ptr %61, align 1
  %1849 = load i32, ptr %63, align 1
  %1850 = trunc i32 %1849 to i16
  %1851 = getelementptr inbounds nuw i8, ptr %4, i64 %1848
  store i16 %1850, ptr %1851, align 1
  %1852 = load i16, ptr %1630, align 1
  %1853 = zext i16 %1852 to i32
  store i32 %1853, ptr %385, align 1
  %1854 = load i8, ptr %1643, align 1
  %1855 = zext i8 %1854 to i32
  store i32 %1855, ptr %177, align 1
  %1856 = zext i32 %1803 to i64
  %1857 = sub i32 %1803, %860
  br label %Handler_0x1a30.exit3.i64

1858:                                             ; preds = %__block_stub_0.21.exit
  %1859 = and i32 %1624, %1164
  store i32 %1859, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %1860 = load i64, ptr %61, align 1
  %1861 = load i32, ptr %63, align 1
  %1862 = trunc i32 %1861 to i16
  %1863 = getelementptr inbounds nuw i8, ptr %4, i64 %1860
  store i16 %1862, ptr %1863, align 1
  %1864 = load i16, ptr %1630, align 1
  %1865 = zext i16 %1864 to i32
  store i32 %1865, ptr %385, align 1
  %1866 = load i8, ptr %1643, align 1
  %1867 = zext i8 %1866 to i32
  store i32 %1867, ptr %177, align 1
  %1868 = zext i32 %1803 to i64
  %1869 = and i32 %1803, %860
  br label %Handler_0x1a30.exit3.i64

1870:                                             ; preds = %__block_stub_0.21.exit
  %1871 = or i32 %1624, %1164
  store i32 %1871, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %1872 = load i64, ptr %61, align 1
  %1873 = load i32, ptr %63, align 1
  %1874 = trunc i32 %1873 to i16
  %1875 = getelementptr inbounds nuw i8, ptr %4, i64 %1872
  store i16 %1874, ptr %1875, align 1
  %1876 = load i16, ptr %1630, align 1
  %1877 = zext i16 %1876 to i32
  store i32 %1877, ptr %385, align 1
  %1878 = load i8, ptr %1643, align 1
  %1879 = zext i8 %1878 to i32
  store i32 %1879, ptr %177, align 1
  %1880 = zext i32 %1803 to i64
  %1881 = or i32 %1803, %860
  br label %Handler_0x1a30.exit3.i64

1882:                                             ; preds = %__block_stub_0.21.exit
  %1883 = xor i32 %1624, %1164
  store i32 %1883, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %1884 = load i64, ptr %61, align 1
  %1885 = load i32, ptr %63, align 1
  %1886 = trunc i32 %1885 to i16
  %1887 = getelementptr inbounds nuw i8, ptr %4, i64 %1884
  store i16 %1886, ptr %1887, align 1
  %1888 = load i16, ptr %1630, align 1
  %1889 = zext i16 %1888 to i32
  store i32 %1889, ptr %385, align 1
  %1890 = load i8, ptr %1643, align 1
  %1891 = zext i8 %1890 to i32
  store i32 %1891, ptr %177, align 1
  %1892 = zext i32 %1803 to i64
  %1893 = xor i32 %1803, %860
  br label %Handler_0x1a30.exit3.i64

1894:                                             ; preds = %__block_stub_0.21.exit
  %1895 = and i32 %1624, 65535
  %1896 = xor i32 %1895, 65535
  store i32 %1896, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %1897 = load i64, ptr %61, align 1
  %1898 = load i32, ptr %63, align 1
  %1899 = trunc i32 %1898 to i16
  %1900 = getelementptr inbounds nuw i8, ptr %4, i64 %1897
  store i16 %1899, ptr %1900, align 1
  %1901 = load i16, ptr %1630, align 1
  %1902 = zext i16 %1901 to i32
  store i32 %1902, ptr %385, align 1
  %1903 = load i8, ptr %1643, align 1
  %1904 = zext i8 %1903 to i32
  store i32 %1904, ptr %177, align 1
  %1905 = zext i32 %1803 to i64
  %1906 = and i32 %1803, 65535
  %1907 = xor i32 %1906, 65535
  br label %Handler_0x1a30.exit3.i64

1908:                                             ; preds = %1819, %1811
  %1909 = phi i32 [ %1624, %1811 ], [ %1821, %1819 ]
  store i32 %1909, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %1910 = load i64, ptr %61, align 1
  %1911 = load i32, ptr %63, align 1
  %1912 = trunc i32 %1911 to i16
  %1913 = getelementptr inbounds nuw i8, ptr %4, i64 %1910
  store i16 %1912, ptr %1913, align 1
  %1914 = load i16, ptr %1630, align 1
  %1915 = zext i16 %1914 to i32
  store i32 %1915, ptr %385, align 1
  %1916 = load i8, ptr %1643, align 1
  %1917 = zext i8 %1916 to i32
  store i32 %1917, ptr %177, align 1
  %1918 = zext i32 %1803 to i64
  %1919 = and i32 %860, 15
  %1920 = trunc nuw nsw i32 %1919 to i8
  switch i8 %1920, label %1921 [
    i8 0, label %Handler_0x1a30.exit3.i64
    i8 1, label %1926
  ]

1921:                                             ; preds = %1908
  %1922 = add nsw i32 %1919, -1
  %1923 = zext nneg i32 %1922 to i64
  %1924 = shl nuw nsw i64 %1918, %1923
  %1925 = trunc i64 %1924 to i32
  br label %1926

1926:                                             ; preds = %1921, %1908
  %1927 = phi i32 [ %1925, %1921 ], [ %1803, %1908 ]
  %1928 = shl i32 %1927, 1
  br label %Handler_0x1a30.exit3.i64

1929:                                             ; preds = %1827, %1825, %1822
  %1930 = phi i32 [ %1832, %1827 ], [ %1624, %1822 ], [ %1826, %1825 ]
  store i32 %1930, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %1931 = load i64, ptr %61, align 1
  %1932 = load i32, ptr %63, align 1
  %1933 = trunc i32 %1932 to i16
  %1934 = getelementptr inbounds nuw i8, ptr %4, i64 %1931
  store i16 %1933, ptr %1934, align 1
  %1935 = load i16, ptr %1630, align 1
  %1936 = zext i16 %1935 to i32
  store i32 %1936, ptr %385, align 1
  %1937 = load i8, ptr %1643, align 1
  %1938 = zext i8 %1937 to i32
  store i32 %1938, ptr %177, align 1
  %1939 = zext i32 %1803 to i64
  %1940 = and i32 %860, 15
  %1941 = trunc nuw nsw i32 %1940 to i8
  switch i8 %1941, label %1944 [
    i8 0, label %Handler_0x1a30.exit3.i64
    i8 1, label %1942
  ]

1942:                                             ; preds = %1929
  %1943 = lshr i32 %1803, 1
  br label %Handler_0x1a30.exit3.i64

1944:                                             ; preds = %1929
  %1945 = add nsw i32 %1940, -1
  %1946 = zext nneg i32 %1945 to i64
  %1947 = lshr i64 %1939, %1946
  %1948 = lshr i64 %1947, 1
  %1949 = trunc nuw nsw i64 %1948 to i32
  br label %Handler_0x1a30.exit3.i64

Handler_0x1a30.exit3.i64:                         ; preds = %1944, %1942, %1929, %1926, %1908, %1894, %1882, %1870, %1858, %1846, %1834
  %1950 = phi i64 [ %1939, %1942 ], [ %1844, %1834 ], [ %1856, %1846 ], [ %1868, %1858 ], [ %1880, %1870 ], [ %1892, %1882 ], [ %1905, %1894 ], [ %1918, %1908 ], [ %1918, %1926 ], [ %1939, %1929 ], [ %1939, %1944 ]
  %1951 = phi i32 [ %1938, %1942 ], [ %1843, %1834 ], [ %1855, %1846 ], [ %1867, %1858 ], [ %1879, %1870 ], [ %1891, %1882 ], [ %1904, %1894 ], [ %1917, %1908 ], [ %1917, %1926 ], [ %1938, %1929 ], [ %1938, %1944 ]
  %1952 = phi i32 [ %1930, %1942 ], [ %1835, %1834 ], [ %1847, %1846 ], [ %1859, %1858 ], [ %1871, %1870 ], [ %1883, %1882 ], [ %1896, %1894 ], [ %1909, %1908 ], [ %1909, %1926 ], [ %1930, %1929 ], [ %1930, %1944 ]
  %1953 = phi i32 [ %1943, %1942 ], [ %1845, %1834 ], [ %1857, %1846 ], [ %1869, %1858 ], [ %1881, %1870 ], [ %1893, %1882 ], [ %1907, %1894 ], [ %1803, %1908 ], [ %1928, %1926 ], [ %1803, %1929 ], [ %1949, %1944 ]
  %1954 = zext i8 %1686 to i64
  %1955 = getelementptr i8, ptr %1642, i64 %1954
  %1956 = load i8, ptr %1955, align 1
  %1957 = zext i8 %1956 to i32
  store i32 %1957, ptr %229, align 1
  %1958 = zext i32 %1953 to i64
  switch i64 %1027, label %1994 [
    i64 0, label %1959
    i64 1, label %1961
    i64 2, label %1963
    i64 3, label %1965
    i64 4, label %1967
    i64 5, label %1969
    i64 6, label %1972
    i64 7, label %1983
  ]

1959:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1960 = add i32 %1953, %860
  br label %Handler_0x1a30.exit4.i65

1961:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1962 = sub i32 %1953, %860
  br label %Handler_0x1a30.exit4.i65

1963:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1964 = and i32 %1953, %860
  br label %Handler_0x1a30.exit4.i65

1965:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1966 = or i32 %1953, %860
  br label %Handler_0x1a30.exit4.i65

1967:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1968 = xor i32 %1953, %860
  br label %Handler_0x1a30.exit4.i65

1969:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1970 = and i32 %1953, 65535
  %1971 = xor i32 %1970, 65535
  br label %Handler_0x1a30.exit4.i65

1972:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1973 = and i32 %860, 15
  %1974 = trunc nuw nsw i32 %1973 to i8
  switch i8 %1974, label %1975 [
    i8 0, label %Handler_0x1a30.exit4.i65
    i8 1, label %1980
  ]

1975:                                             ; preds = %1972
  %1976 = add nsw i32 %1973, -1
  %1977 = zext nneg i32 %1976 to i64
  %1978 = shl nuw nsw i64 %1958, %1977
  %1979 = trunc i64 %1978 to i32
  br label %1980

1980:                                             ; preds = %1975, %1972
  %1981 = phi i32 [ %1979, %1975 ], [ %1953, %1972 ]
  %1982 = shl i32 %1981, 1
  br label %Handler_0x1a30.exit4.i65

1983:                                             ; preds = %Handler_0x1a30.exit3.i64
  %1984 = and i32 %860, 15
  %1985 = trunc nuw nsw i32 %1984 to i8
  switch i8 %1985, label %1988 [
    i8 0, label %Handler_0x1a30.exit4.i65
    i8 1, label %1986
  ]

1986:                                             ; preds = %1983
  %1987 = lshr i32 %1953, 1
  br label %Handler_0x1a30.exit4.i65

1988:                                             ; preds = %1983
  %1989 = add nsw i32 %1984, -1
  %1990 = zext nneg i32 %1989 to i64
  %1991 = lshr i64 %1958, %1990
  %1992 = lshr i64 %1991, 1
  %1993 = trunc nuw nsw i64 %1992 to i32
  br label %Handler_0x1a30.exit4.i65

1994:                                             ; preds = %Handler_0x1a30.exit3.i64
  unreachable

Handler_0x1a30.exit4.i65:                         ; preds = %1988, %1986, %1983, %1980, %1972, %1969, %1967, %1965, %1963, %1961, %1959
  %1995 = phi i32 [ %1987, %1986 ], [ %1960, %1959 ], [ %1962, %1961 ], [ %1964, %1963 ], [ %1966, %1965 ], [ %1968, %1967 ], [ %1971, %1969 ], [ %1953, %1972 ], [ %1982, %1980 ], [ %1953, %1983 ], [ %1993, %1988 ]
  store i32 %1995, ptr %228, align 1
  %1996 = zext i32 %1766 to i64
  switch i64 %1729, label %2032 [
    i64 0, label %1997
    i64 1, label %1999
    i64 2, label %2001
    i64 3, label %2003
    i64 4, label %2005
    i64 5, label %2007
    i64 6, label %2010
    i64 7, label %2021
  ]

1997:                                             ; preds = %Handler_0x1a30.exit4.i65
  %1998 = add i32 %1995, %1766
  br label %Handler_0x1a30.exit5.i66

1999:                                             ; preds = %Handler_0x1a30.exit4.i65
  %2000 = sub i32 %1766, %1995
  br label %Handler_0x1a30.exit5.i66

2001:                                             ; preds = %Handler_0x1a30.exit4.i65
  %2002 = and i32 %1995, %1766
  br label %Handler_0x1a30.exit5.i66

2003:                                             ; preds = %Handler_0x1a30.exit4.i65
  %2004 = or i32 %1995, %1766
  br label %Handler_0x1a30.exit5.i66

2005:                                             ; preds = %Handler_0x1a30.exit4.i65
  %2006 = xor i32 %1995, %1766
  br label %Handler_0x1a30.exit5.i66

2007:                                             ; preds = %Handler_0x1a30.exit4.i65
  %2008 = and i32 %1766, 65535
  %2009 = xor i32 %2008, 65535
  br label %Handler_0x1a30.exit5.i66

2010:                                             ; preds = %Handler_0x1a30.exit4.i65
  %2011 = and i32 %1995, 15
  %2012 = trunc nuw nsw i32 %2011 to i8
  switch i8 %2012, label %2013 [
    i8 0, label %Handler_0x1a30.exit5.i66
    i8 1, label %2018
  ]

2013:                                             ; preds = %2010
  %2014 = add nsw i32 %2011, -1
  %2015 = zext nneg i32 %2014 to i64
  %2016 = shl nuw nsw i64 %1996, %2015
  %2017 = trunc i64 %2016 to i32
  br label %2018

2018:                                             ; preds = %2013, %2010
  %2019 = phi i32 [ %2017, %2013 ], [ %1766, %2010 ]
  %2020 = shl i32 %2019, 1
  br label %Handler_0x1a30.exit5.i66

2021:                                             ; preds = %Handler_0x1a30.exit4.i65
  %2022 = and i32 %1995, 15
  %2023 = trunc nuw nsw i32 %2022 to i8
  switch i8 %2023, label %2026 [
    i8 0, label %Handler_0x1a30.exit5.i66
    i8 1, label %2024
  ]

2024:                                             ; preds = %2021
  %2025 = lshr i32 %1766, 1
  br label %Handler_0x1a30.exit5.i66

2026:                                             ; preds = %2021
  %2027 = add nsw i32 %2022, -1
  %2028 = zext nneg i32 %2027 to i64
  %2029 = lshr i64 %1996, %2028
  %2030 = lshr i64 %2029, 1
  %2031 = trunc nuw nsw i64 %2030 to i32
  br label %Handler_0x1a30.exit5.i66

2032:                                             ; preds = %Handler_0x1a30.exit4.i65
  unreachable

Handler_0x1a30.exit5.i66:                         ; preds = %2026, %2024, %2021, %2018, %2010, %2007, %2005, %2003, %2001, %1999, %1997
  %2033 = phi i32 [ %2025, %2024 ], [ %1998, %1997 ], [ %2000, %1999 ], [ %2002, %2001 ], [ %2004, %2003 ], [ %2006, %2005 ], [ %2009, %2007 ], [ %1766, %2010 ], [ %2020, %2018 ], [ %1766, %2021 ], [ %2031, %2026 ]
  store i32 %2033, ptr %129, align 1
  store i32 %438, ptr %68, align 1
  store i32 2, ptr %187, align 1
  switch i64 %1168, label %2069 [
    i64 0, label %2034
    i64 1, label %2036
    i64 2, label %2038
    i64 3, label %2040
    i64 4, label %2042
    i64 5, label %2044
    i64 6, label %2047
    i64 7, label %2058
  ]

2034:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2035 = add i32 %1803, %860
  br label %Handler_0x1a30.exit6.i67

2036:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2037 = sub i32 %1803, %860
  br label %Handler_0x1a30.exit6.i67

2038:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2039 = and i32 %1803, %860
  br label %Handler_0x1a30.exit6.i67

2040:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2041 = or i32 %1803, %860
  br label %Handler_0x1a30.exit6.i67

2042:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2043 = xor i32 %1803, %860
  br label %Handler_0x1a30.exit6.i67

2044:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2045 = and i32 %1803, 65535
  %2046 = xor i32 %2045, 65535
  br label %Handler_0x1a30.exit6.i67

2047:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2048 = and i32 %860, 15
  %2049 = trunc nuw nsw i32 %2048 to i8
  switch i8 %2049, label %2050 [
    i8 0, label %Handler_0x1a30.exit6.i67
    i8 1, label %2055
  ]

2050:                                             ; preds = %2047
  %2051 = add nsw i32 %2048, -1
  %2052 = zext nneg i32 %2051 to i64
  %2053 = shl nuw nsw i64 %1950, %2052
  %2054 = trunc i64 %2053 to i32
  br label %2055

2055:                                             ; preds = %2050, %2047
  %2056 = phi i32 [ %2054, %2050 ], [ %1803, %2047 ]
  %2057 = shl i32 %2056, 1
  br label %Handler_0x1a30.exit6.i67

2058:                                             ; preds = %Handler_0x1a30.exit5.i66
  %2059 = and i32 %860, 15
  %2060 = trunc nuw nsw i32 %2059 to i8
  switch i8 %2060, label %2063 [
    i8 0, label %Handler_0x1a30.exit6.i67
    i8 1, label %2061
  ]

2061:                                             ; preds = %2058
  %2062 = lshr i32 %1803, 1
  br label %Handler_0x1a30.exit6.i67

2063:                                             ; preds = %2058
  %2064 = add nsw i32 %2059, -1
  %2065 = zext nneg i32 %2064 to i64
  %2066 = lshr i64 %1950, %2065
  %2067 = lshr i64 %2066, 1
  %2068 = trunc nuw nsw i64 %2067 to i32
  br label %Handler_0x1a30.exit6.i67

2069:                                             ; preds = %Handler_0x1a30.exit5.i66
  unreachable

Handler_0x1a30.exit6.i67:                         ; preds = %2063, %2061, %2058, %2055, %2047, %2044, %2042, %2040, %2038, %2036, %2034
  %2070 = phi i32 [ %2062, %2061 ], [ %2035, %2034 ], [ %2037, %2036 ], [ %2039, %2038 ], [ %2041, %2040 ], [ %2043, %2042 ], [ %2046, %2044 ], [ %1803, %2047 ], [ %2057, %2055 ], [ %1803, %2058 ], [ %2068, %2063 ]
  store i32 %2070, ptr %386, align 1
  store i32 %545, ptr %388, align 1
  %2071 = load i64, ptr %397, align 1
  %2072 = load i32, ptr %398, align 1
  %2073 = trunc i32 %2072 to i16
  %2074 = getelementptr inbounds nuw i8, ptr %4, i64 %2071
  store i16 %2073, ptr %2074, align 1
  %2075 = load i32, ptr %169, align 1
  %2076 = icmp ult i32 %2075, %1207
  br i1 %2076, label %__block_stub_0.3.exit, label %inst_0x1dba.i7.i68

inst_0x1dba.i7.i68:                               ; preds = %Handler_0x1a30.exit6.i67
  tail call void @exit(i32 1) #5
  unreachable

__block_stub_0.3.exit:                            ; preds = %Handler_0x1a30.exit6.i67
  %2077 = load i64, ptr %61, align 1
  %2078 = load i32, ptr %408, align 1
  %2079 = trunc i32 %2078 to i16
  %2080 = getelementptr inbounds nuw i8, ptr %4, i64 %2077
  store i16 %2079, ptr %2080, align 1
  store i16 2, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 15, ptr inttoptr (i64 99656 to ptr), align 2
  store i16 4, ptr inttoptr (i64 99660 to ptr), align 2
  store i16 15, ptr inttoptr (i64 99664 to ptr), align 2
  %2081 = load i16, ptr %1161, align 1
  %2082 = zext i16 %2081 to i32
  store i32 %2082, ptr %5, align 1
  store i32 4, ptr %6, align 1
  %2083 = zext i32 %1952 to i64
  switch i64 %1168, label %2106 [
    i64 0, label %2107
    i64 1, label %2116
    i64 2, label %2125
    i64 3, label %2134
    i64 4, label %2143
    i64 5, label %2152
    i64 6, label %2084
    i64 7, label %2095
  ]

2084:                                             ; preds = %__block_stub_0.3.exit
  %2085 = and i32 %1164, 15
  %2086 = trunc nuw nsw i32 %2085 to i8
  switch i8 %2086, label %2087 [
    i8 0, label %2163
    i8 1, label %2092
  ]

2087:                                             ; preds = %2084
  %2088 = add nsw i32 %2085, -1
  %2089 = zext nneg i32 %2088 to i64
  %2090 = shl nuw nsw i64 %2083, %2089
  %2091 = trunc i64 %2090 to i32
  br label %2092

2092:                                             ; preds = %2087, %2084
  %2093 = phi i32 [ %2091, %2087 ], [ %1952, %2084 ]
  %2094 = shl i32 %2093, 1
  br label %2163

2095:                                             ; preds = %__block_stub_0.3.exit
  %2096 = and i32 %1164, 15
  %2097 = trunc nuw nsw i32 %2096 to i8
  switch i8 %2097, label %2100 [
    i8 0, label %2182
    i8 1, label %2098
  ]

2098:                                             ; preds = %2095
  %2099 = lshr i32 %1952, 1
  br label %2182

2100:                                             ; preds = %2095
  %2101 = add nsw i32 %2096, -1
  %2102 = zext nneg i32 %2101 to i64
  %2103 = lshr i64 %2083, %2102
  %2104 = lshr i64 %2103, 1
  %2105 = trunc nuw nsw i64 %2104 to i32
  br label %2182

2106:                                             ; preds = %__block_stub_0.3.exit
  unreachable

2107:                                             ; preds = %__block_stub_0.3.exit
  %2108 = add i32 %1952, %1164
  store i32 %2108, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %2109 = load i64, ptr %61, align 1
  %2110 = load i32, ptr %63, align 1
  %2111 = trunc i32 %2110 to i16
  %2112 = getelementptr inbounds nuw i8, ptr %4, i64 %2109
  store i16 %2111, ptr %2112, align 1
  store i32 0, ptr %67, align 1
  %2113 = load i16, ptr %409, align 1
  %2114 = zext i16 %2113 to i32
  store i32 %2114, ptr %122, align 1
  store i32 15, ptr %123, align 1
  store i32 %1023, ptr %124, align 1
  %2115 = add i32 %2033, %1024
  br label %Handler_0x1a30.exit1.i73

2116:                                             ; preds = %__block_stub_0.3.exit
  %2117 = sub i32 %1952, %1164
  store i32 %2117, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %2118 = load i64, ptr %61, align 1
  %2119 = load i32, ptr %63, align 1
  %2120 = trunc i32 %2119 to i16
  %2121 = getelementptr inbounds nuw i8, ptr %4, i64 %2118
  store i16 %2120, ptr %2121, align 1
  store i32 0, ptr %67, align 1
  %2122 = load i16, ptr %409, align 1
  %2123 = zext i16 %2122 to i32
  store i32 %2123, ptr %122, align 1
  store i32 15, ptr %123, align 1
  store i32 %1023, ptr %124, align 1
  %2124 = sub i32 %2033, %1024
  br label %Handler_0x1a30.exit1.i73

2125:                                             ; preds = %__block_stub_0.3.exit
  %2126 = and i32 %1952, %1164
  store i32 %2126, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %2127 = load i64, ptr %61, align 1
  %2128 = load i32, ptr %63, align 1
  %2129 = trunc i32 %2128 to i16
  %2130 = getelementptr inbounds nuw i8, ptr %4, i64 %2127
  store i16 %2129, ptr %2130, align 1
  store i32 0, ptr %67, align 1
  %2131 = load i16, ptr %409, align 1
  %2132 = zext i16 %2131 to i32
  store i32 %2132, ptr %122, align 1
  store i32 15, ptr %123, align 1
  store i32 %1023, ptr %124, align 1
  %2133 = and i32 %2033, %1024
  br label %Handler_0x1a30.exit1.i73

2134:                                             ; preds = %__block_stub_0.3.exit
  %2135 = or i32 %1952, %1164
  store i32 %2135, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %2136 = load i64, ptr %61, align 1
  %2137 = load i32, ptr %63, align 1
  %2138 = trunc i32 %2137 to i16
  %2139 = getelementptr inbounds nuw i8, ptr %4, i64 %2136
  store i16 %2138, ptr %2139, align 1
  store i32 0, ptr %67, align 1
  %2140 = load i16, ptr %409, align 1
  %2141 = zext i16 %2140 to i32
  store i32 %2141, ptr %122, align 1
  store i32 15, ptr %123, align 1
  store i32 %1023, ptr %124, align 1
  %2142 = or i32 %2033, %1024
  br label %Handler_0x1a30.exit1.i73

2143:                                             ; preds = %__block_stub_0.3.exit
  %2144 = xor i32 %1952, %1164
  store i32 %2144, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %2145 = load i64, ptr %61, align 1
  %2146 = load i32, ptr %63, align 1
  %2147 = trunc i32 %2146 to i16
  %2148 = getelementptr inbounds nuw i8, ptr %4, i64 %2145
  store i16 %2147, ptr %2148, align 1
  store i32 0, ptr %67, align 1
  %2149 = load i16, ptr %409, align 1
  %2150 = zext i16 %2149 to i32
  store i32 %2150, ptr %122, align 1
  store i32 15, ptr %123, align 1
  store i32 %1023, ptr %124, align 1
  %2151 = xor i32 %2033, %1024
  br label %Handler_0x1a30.exit1.i73

2152:                                             ; preds = %__block_stub_0.3.exit
  %2153 = and i32 %1952, 65535
  %2154 = xor i32 %2153, 65535
  store i32 %2154, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %2155 = load i64, ptr %61, align 1
  %2156 = load i32, ptr %63, align 1
  %2157 = trunc i32 %2156 to i16
  %2158 = getelementptr inbounds nuw i8, ptr %4, i64 %2155
  store i16 %2157, ptr %2158, align 1
  store i32 0, ptr %67, align 1
  %2159 = load i16, ptr %409, align 1
  %2160 = zext i16 %2159 to i32
  store i32 %2160, ptr %122, align 1
  store i32 15, ptr %123, align 1
  store i32 %1023, ptr %124, align 1
  %2161 = and i32 %2033, 65535
  %2162 = xor i32 %2161, 65535
  br label %Handler_0x1a30.exit1.i73

2163:                                             ; preds = %2092, %2084
  %2164 = phi i32 [ %1952, %2084 ], [ %2094, %2092 ]
  store i32 %2164, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %2165 = load i64, ptr %61, align 1
  %2166 = load i32, ptr %63, align 1
  %2167 = trunc i32 %2166 to i16
  %2168 = getelementptr inbounds nuw i8, ptr %4, i64 %2165
  store i16 %2167, ptr %2168, align 1
  store i32 0, ptr %67, align 1
  %2169 = load i16, ptr %409, align 1
  %2170 = zext i16 %2169 to i32
  store i32 %2170, ptr %122, align 1
  store i32 15, ptr %123, align 1
  store i32 %1023, ptr %124, align 1
  %2171 = and i32 %1024, 15
  %2172 = trunc nuw nsw i32 %2171 to i8
  switch i8 %2172, label %2173 [
    i8 0, label %Handler_0x1a30.exit1.i73
    i8 1, label %2179
  ]

2173:                                             ; preds = %2163
  %2174 = zext i32 %2033 to i64
  %2175 = add nsw i32 %2171, -1
  %2176 = zext nneg i32 %2175 to i64
  %2177 = shl nuw nsw i64 %2174, %2176
  %2178 = trunc i64 %2177 to i32
  br label %2179

2179:                                             ; preds = %2173, %2163
  %2180 = phi i32 [ %2178, %2173 ], [ %2033, %2163 ]
  %2181 = shl i32 %2180, 1
  br label %Handler_0x1a30.exit1.i73

2182:                                             ; preds = %2100, %2098, %2095
  %2183 = phi i32 [ %2105, %2100 ], [ %1952, %2095 ], [ %2099, %2098 ]
  store i32 %2183, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %2184 = load i64, ptr %61, align 1
  %2185 = load i32, ptr %63, align 1
  %2186 = trunc i32 %2185 to i16
  %2187 = getelementptr inbounds nuw i8, ptr %4, i64 %2184
  store i16 %2186, ptr %2187, align 1
  store i32 0, ptr %67, align 1
  %2188 = load i16, ptr %409, align 1
  %2189 = zext i16 %2188 to i32
  store i32 %2189, ptr %122, align 1
  store i32 15, ptr %123, align 1
  store i32 %1023, ptr %124, align 1
  %2190 = and i32 %1024, 15
  %2191 = trunc nuw nsw i32 %2190 to i8
  switch i8 %2191, label %2194 [
    i8 0, label %Handler_0x1a30.exit1.i73
    i8 1, label %2192
  ]

2192:                                             ; preds = %2182
  %2193 = lshr i32 %2033, 1
  br label %Handler_0x1a30.exit1.i73

2194:                                             ; preds = %2182
  %2195 = zext i32 %2033 to i64
  %2196 = add nsw i32 %2190, -1
  %2197 = zext nneg i32 %2196 to i64
  %2198 = lshr i64 %2195, %2197
  %2199 = lshr i64 %2198, 1
  %2200 = trunc nuw nsw i64 %2199 to i32
  br label %Handler_0x1a30.exit1.i73

Handler_0x1a30.exit1.i73:                         ; preds = %2194, %2192, %2182, %2179, %2163, %2152, %2143, %2134, %2125, %2116, %2107
  %2201 = phi i32 [ %2189, %2192 ], [ %2114, %2107 ], [ %2123, %2116 ], [ %2132, %2125 ], [ %2141, %2134 ], [ %2150, %2143 ], [ %2160, %2152 ], [ %2170, %2163 ], [ %2170, %2179 ], [ %2189, %2182 ], [ %2189, %2194 ]
  %2202 = phi i32 [ %2183, %2192 ], [ %2108, %2107 ], [ %2117, %2116 ], [ %2126, %2125 ], [ %2135, %2134 ], [ %2144, %2143 ], [ %2154, %2152 ], [ %2164, %2163 ], [ %2164, %2179 ], [ %2183, %2182 ], [ %2183, %2194 ]
  %2203 = phi i32 [ %2193, %2192 ], [ %2115, %2107 ], [ %2124, %2116 ], [ %2133, %2125 ], [ %2142, %2134 ], [ %2151, %2143 ], [ %2162, %2152 ], [ %2033, %2163 ], [ %2181, %2179 ], [ %2033, %2182 ], [ %2200, %2194 ]
  store i32 %2203, ptr %129, align 1
  store i32 %438, ptr %68, align 1
  %2204 = load i32, ptr %173, align 1
  %2205 = icmp ult i32 %2075, %2204
  br i1 %2205, label %__block_stub_0.20.exit, label %inst_0x1dba.i2.i74

inst_0x1dba.i2.i74:                               ; preds = %Handler_0x1a30.exit1.i73
  tail call void @exit(i32 1) #5
  unreachable

__block_stub_0.20.exit:                           ; preds = %Handler_0x1a30.exit1.i73
  %2206 = zext nneg i32 %1951 to i64
  %2207 = load i64, ptr %180, align 1
  %2208 = getelementptr i8, ptr %4, i64 %2207
  %2209 = getelementptr i8, ptr %2208, i64 %2206
  %2210 = load i8, ptr %2209, align 1
  %2211 = zext i8 %2210 to i32
  store i32 %2211, ptr %186, align 1
  %2212 = load i32, ptr %321, align 1
  %2213 = and i32 %2212, 255
  %2214 = load i16, ptr %324, align 1
  %2215 = icmp eq i16 %2214, 0
  %2216 = zext i1 %2215 to i8
  store i8 %2216, ptr %328, align 1
  %2217 = load i32, ptr %324, align 1
  %2218 = lshr i32 %2217, 15
  %2219 = trunc i32 %2218 to i8
  %2220 = and i8 %2219, 1
  store i8 %2220, ptr %333, align 1
  store i32 %2213, ptr %321, align 1
  %2221 = load i32, ptr %334, align 1
  %2222 = trunc i32 %2221 to i16
  store i16 %2222, ptr %410, align 1
  %2223 = load i16, ptr %1161, align 1
  %2224 = zext i16 %2223 to i32
  store i32 %2224, ptr %5, align 1
  %2225 = zext i32 %2202 to i64
  switch i64 %1168, label %2262 [
    i64 0, label %2263
    i64 1, label %2273
    i64 2, label %2283
    i64 3, label %2292
    i64 4, label %2301
    i64 5, label %2309
    i64 6, label %2226
    i64 7, label %2244
  ]

2226:                                             ; preds = %__block_stub_0.20.exit
  %2227 = and i32 %1164, 15
  %2228 = trunc nuw nsw i32 %2227 to i8
  switch i8 %2228, label %2318 [
    i8 0, label %.thread
    i8 1, label %.thread165
  ]

.thread165:                                       ; preds = %2226
  %2229 = shl i32 %2202, 1
  %2230 = load i64, ptr %61, align 1
  %2231 = load i32, ptr %63, align 1
  %2232 = trunc i32 %2231 to i16
  %2233 = getelementptr inbounds nuw i8, ptr %4, i64 %2230
  store i16 %2232, ptr %2233, align 1
  store i32 %438, ptr %68, align 1
  %2234 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 21, ptr inttoptr (i64 99664 to ptr), align 2
  %2235 = load i16, ptr %1161, align 1
  %2236 = zext i16 %2235 to i32
  store i32 %2236, ptr %5, align 1
  br label %2332

.thread:                                          ; preds = %2226
  %2237 = load i64, ptr %61, align 1
  %2238 = load i32, ptr %63, align 1
  %2239 = trunc i32 %2238 to i16
  %2240 = getelementptr inbounds nuw i8, ptr %4, i64 %2237
  store i16 %2239, ptr %2240, align 1
  store i32 %438, ptr %68, align 1
  %2241 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 21, ptr inttoptr (i64 99664 to ptr), align 2
  %2242 = load i16, ptr %1161, align 1
  %2243 = zext i16 %2242 to i32
  store i32 %2243, ptr %5, align 1
  br label %Handler_0x1d90.exit.i81

2244:                                             ; preds = %__block_stub_0.20.exit
  %2245 = and i32 %1164, 15
  %2246 = trunc nuw nsw i32 %2245 to i8
  switch i8 %2246, label %2336 [
    i8 0, label %.thread166
    i8 1, label %.thread168
  ]

.thread166:                                       ; preds = %2244
  %2247 = load i64, ptr %61, align 1
  %2248 = load i32, ptr %63, align 1
  %2249 = trunc i32 %2248 to i16
  %2250 = getelementptr inbounds nuw i8, ptr %4, i64 %2247
  store i16 %2249, ptr %2250, align 1
  store i32 %438, ptr %68, align 1
  %2251 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 21, ptr inttoptr (i64 99664 to ptr), align 2
  %2252 = load i16, ptr %1161, align 1
  %2253 = zext i16 %2252 to i32
  store i32 %2253, ptr %5, align 1
  br label %Handler_0x1d90.exit.i81

.thread168:                                       ; preds = %2244
  %2254 = lshr i32 %2202, 2
  %2255 = load i64, ptr %61, align 1
  %2256 = load i32, ptr %63, align 1
  %2257 = trunc i32 %2256 to i16
  %2258 = getelementptr inbounds nuw i8, ptr %4, i64 %2255
  store i16 %2257, ptr %2258, align 1
  store i32 %438, ptr %68, align 1
  %2259 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 21, ptr inttoptr (i64 99664 to ptr), align 2
  %2260 = load i16, ptr %1161, align 1
  %2261 = zext i16 %2260 to i32
  store i32 %2261, ptr %5, align 1
  br label %Handler_0x1d90.exit.i81

2262:                                             ; preds = %__block_stub_0.20.exit
  unreachable

2263:                                             ; preds = %__block_stub_0.20.exit
  %2264 = load i64, ptr %61, align 1
  %2265 = load i32, ptr %63, align 1
  %2266 = trunc i32 %2265 to i16
  %2267 = getelementptr inbounds nuw i8, ptr %4, i64 %2264
  store i16 %2266, ptr %2267, align 1
  %2268 = load i32, ptr %71, align 1
  store i16 21, ptr inttoptr (i64 99664 to ptr), align 2
  %2269 = load i16, ptr %1161, align 1
  %2270 = zext i16 %2269 to i32
  store i32 %2270, ptr %5, align 1
  %2271 = shl i32 %1164, 1
  %2272 = add i32 %2202, %2271
  br label %Handler_0x1d90.exit.i81

2273:                                             ; preds = %__block_stub_0.20.exit
  %2274 = load i64, ptr %61, align 1
  %2275 = load i32, ptr %63, align 1
  %2276 = trunc i32 %2275 to i16
  %2277 = getelementptr inbounds nuw i8, ptr %4, i64 %2274
  store i16 %2276, ptr %2277, align 1
  store i32 %438, ptr %68, align 1
  %2278 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 21, ptr inttoptr (i64 99664 to ptr), align 2
  %2279 = load i16, ptr %1161, align 1
  %2280 = zext i16 %2279 to i32
  store i32 %2280, ptr %5, align 1
  %2281 = shl i32 %1164, 1
  %2282 = sub i32 %2202, %2281
  br label %Handler_0x1d90.exit.i81

2283:                                             ; preds = %__block_stub_0.20.exit
  %2284 = and i32 %2202, %1164
  %2285 = load i64, ptr %61, align 1
  %2286 = load i32, ptr %63, align 1
  %2287 = trunc i32 %2286 to i16
  %2288 = getelementptr inbounds nuw i8, ptr %4, i64 %2285
  store i16 %2287, ptr %2288, align 1
  store i32 %438, ptr %68, align 1
  %2289 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 21, ptr inttoptr (i64 99664 to ptr), align 2
  %2290 = load i16, ptr %1161, align 1
  %2291 = zext i16 %2290 to i32
  store i32 %2291, ptr %5, align 1
  br label %Handler_0x1d90.exit.i81

2292:                                             ; preds = %__block_stub_0.20.exit
  %2293 = or i32 %2202, %1164
  %2294 = load i64, ptr %61, align 1
  %2295 = load i32, ptr %63, align 1
  %2296 = trunc i32 %2295 to i16
  %2297 = getelementptr inbounds nuw i8, ptr %4, i64 %2294
  store i16 %2296, ptr %2297, align 1
  store i32 %438, ptr %68, align 1
  %2298 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 21, ptr inttoptr (i64 99664 to ptr), align 2
  %2299 = load i16, ptr %1161, align 1
  %2300 = zext i16 %2299 to i32
  store i32 %2300, ptr %5, align 1
  br label %Handler_0x1d90.exit.i81

2301:                                             ; preds = %__block_stub_0.20.exit
  %2302 = load i64, ptr %61, align 1
  %2303 = load i32, ptr %63, align 1
  %2304 = trunc i32 %2303 to i16
  %2305 = getelementptr inbounds nuw i8, ptr %4, i64 %2302
  store i16 %2304, ptr %2305, align 1
  store i32 %438, ptr %68, align 1
  %2306 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 21, ptr inttoptr (i64 99664 to ptr), align 2
  %2307 = load i16, ptr %1161, align 1
  %2308 = zext i16 %2307 to i32
  store i32 %2308, ptr %5, align 1
  br label %Handler_0x1d90.exit.i81

2309:                                             ; preds = %__block_stub_0.20.exit
  %2310 = and i32 %2202, 65535
  %2311 = load i64, ptr %61, align 1
  %2312 = load i32, ptr %63, align 1
  %2313 = trunc i32 %2312 to i16
  %2314 = getelementptr inbounds nuw i8, ptr %4, i64 %2311
  store i16 %2313, ptr %2314, align 1
  store i32 %438, ptr %68, align 1
  %2315 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 21, ptr inttoptr (i64 99664 to ptr), align 2
  %2316 = load i16, ptr %1161, align 1
  %2317 = zext i16 %2316 to i32
  store i32 %2317, ptr %5, align 1
  br label %Handler_0x1d90.exit.i81

2318:                                             ; preds = %2226
  %2319 = add nsw i32 %2227, -1
  %2320 = zext nneg i32 %2319 to i64
  %2321 = shl nuw nsw i64 %2225, %2320
  %2322 = shl nuw i64 %2321, 1
  %2323 = load i64, ptr %61, align 1
  %2324 = load i32, ptr %63, align 1
  %2325 = trunc i32 %2324 to i16
  %2326 = getelementptr inbounds nuw i8, ptr %4, i64 %2323
  store i16 %2325, ptr %2326, align 1
  store i32 %438, ptr %68, align 1
  %2327 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 21, ptr inttoptr (i64 99664 to ptr), align 2
  %2328 = load i16, ptr %1161, align 1
  %2329 = zext i16 %2328 to i32
  store i32 %2329, ptr %5, align 1
  %2330 = shl i64 %2322, %2320
  %2331 = trunc i64 %2330 to i32
  br label %2332

2332:                                             ; preds = %2318, %.thread165
  %2333 = phi i32 [ %2327, %2318 ], [ %2234, %.thread165 ]
  %2334 = phi i32 [ %2331, %2318 ], [ %2229, %.thread165 ]
  %2335 = shl i32 %2334, 1
  br label %Handler_0x1d90.exit.i81

2336:                                             ; preds = %2244
  %2337 = add nsw i32 %2245, -1
  %2338 = zext nneg i32 %2337 to i64
  %2339 = lshr i64 %2225, %2338
  %2340 = lshr i64 %2339, 1
  %2341 = load i64, ptr %61, align 1
  %2342 = load i32, ptr %63, align 1
  %2343 = trunc i32 %2342 to i16
  %2344 = getelementptr inbounds nuw i8, ptr %4, i64 %2341
  store i16 %2343, ptr %2344, align 1
  store i32 %438, ptr %68, align 1
  %2345 = load i32, ptr %71, align 1
  store i16 3, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 8, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 21, ptr inttoptr (i64 99664 to ptr), align 2
  %2346 = load i16, ptr %1161, align 1
  %2347 = zext i16 %2346 to i32
  store i32 %2347, ptr %5, align 1
  %2348 = lshr i64 %2340, %2338
  %2349 = lshr i64 %2348, 1
  %2350 = trunc nuw nsw i64 %2349 to i32
  br label %Handler_0x1d90.exit.i81

Handler_0x1d90.exit.i81:                          ; preds = %2336, %2332, %2309, %2301, %2292, %2283, %2273, %2263, %.thread168, %.thread166, %.thread
  %2351 = phi i32 [ %2259, %.thread168 ], [ %2268, %2263 ], [ %2278, %2273 ], [ %2289, %2283 ], [ %2298, %2292 ], [ %2306, %2301 ], [ %2315, %2309 ], [ %2251, %.thread166 ], [ %2333, %2332 ], [ %2241, %.thread ], [ %2345, %2336 ]
  %2352 = phi i32 [ %2254, %.thread168 ], [ %2272, %2263 ], [ %2282, %2273 ], [ %2284, %2283 ], [ %2293, %2292 ], [ %2202, %2301 ], [ %2310, %2309 ], [ %2202, %.thread166 ], [ %2335, %2332 ], [ %2202, %.thread ], [ %2350, %2336 ]
  %2353 = trunc i32 %2351 to i16
  %2354 = load i64, ptr %61, align 1
  %2355 = load i32, ptr %63, align 1
  %2356 = trunc i32 %2355 to i16
  %2357 = getelementptr inbounds nuw i8, ptr %4, i64 %2354
  store i16 %2356, ptr %2357, align 1
  %2358 = load i16, ptr %412, align 1
  %2359 = zext i16 %2358 to i32
  %2360 = load i32, ptr %127, align 1
  %2361 = zext i32 %2203 to i64
  %2362 = load i64, ptr %413, align 1
  %2363 = add i64 %2362, -6368
  %2364 = tail call i64 @llvm.fshl.i64(i64 %2363, i64 %2363, i64 60)
  switch i64 %2364, label %2400 [
    i64 0, label %2365
    i64 1, label %2367
    i64 2, label %2369
    i64 3, label %2371
    i64 4, label %2373
    i64 5, label %2375
    i64 6, label %2378
    i64 7, label %2389
  ]

2365:                                             ; preds = %Handler_0x1d90.exit.i81
  %2366 = add i32 %2360, %2203
  br label %__block_stub_0.18.exit

2367:                                             ; preds = %Handler_0x1d90.exit.i81
  %2368 = sub i32 %2203, %2360
  br label %__block_stub_0.18.exit

2369:                                             ; preds = %Handler_0x1d90.exit.i81
  %2370 = and i32 %2360, %2203
  br label %__block_stub_0.18.exit

2371:                                             ; preds = %Handler_0x1d90.exit.i81
  %2372 = or i32 %2360, %2203
  br label %__block_stub_0.18.exit

2373:                                             ; preds = %Handler_0x1d90.exit.i81
  %2374 = xor i32 %2360, %2203
  br label %__block_stub_0.18.exit

2375:                                             ; preds = %Handler_0x1d90.exit.i81
  %2376 = and i32 %2203, 65535
  %2377 = xor i32 %2376, 65535
  br label %__block_stub_0.18.exit

2378:                                             ; preds = %Handler_0x1d90.exit.i81
  %2379 = and i32 %2360, 15
  %2380 = trunc nuw nsw i32 %2379 to i8
  switch i8 %2380, label %2381 [
    i8 0, label %__block_stub_0.18.exit
    i8 1, label %2386
  ]

2381:                                             ; preds = %2378
  %2382 = add nsw i32 %2379, -1
  %2383 = zext nneg i32 %2382 to i64
  %2384 = shl nuw nsw i64 %2361, %2383
  %2385 = trunc i64 %2384 to i32
  br label %2386

2386:                                             ; preds = %2381, %2378
  %2387 = phi i32 [ %2385, %2381 ], [ %2203, %2378 ]
  %2388 = shl i32 %2387, 1
  br label %__block_stub_0.18.exit

2389:                                             ; preds = %Handler_0x1d90.exit.i81
  %2390 = and i32 %2360, 15
  %2391 = trunc nuw nsw i32 %2390 to i8
  switch i8 %2391, label %2394 [
    i8 0, label %__block_stub_0.18.exit
    i8 1, label %2392
  ]

2392:                                             ; preds = %2389
  %2393 = lshr i32 %2203, 1
  br label %__block_stub_0.18.exit

2394:                                             ; preds = %2389
  %2395 = add nsw i32 %2390, -1
  %2396 = zext nneg i32 %2395 to i64
  %2397 = lshr i64 %2361, %2396
  %2398 = lshr i64 %2397, 1
  %2399 = trunc nuw nsw i64 %2398 to i32
  br label %__block_stub_0.18.exit

2400:                                             ; preds = %Handler_0x1d90.exit.i81
  unreachable

__block_stub_0.18.exit:                           ; preds = %2394, %2392, %2389, %2386, %2378, %2375, %2373, %2371, %2369, %2367, %2365
  %2401 = phi i32 [ %2393, %2392 ], [ %2366, %2365 ], [ %2368, %2367 ], [ %2370, %2369 ], [ %2372, %2371 ], [ %2374, %2373 ], [ %2377, %2375 ], [ %2203, %2378 ], [ %2388, %2386 ], [ %2203, %2389 ], [ %2399, %2394 ]
  %2402 = load i32, ptr %402, align 1
  %2403 = lshr i32 %2402, 15
  %2404 = trunc i32 %2403 to i8
  %2405 = and i8 %2404, 1
  %2406 = lshr i32 %2402, 16
  %2407 = trunc i32 %2406 to i8
  %2408 = and i8 %2407, 1
  store i16 %2353, ptr %411, align 1
  %2409 = load i16, ptr %1161, align 1
  %2410 = zext i16 %2409 to i32
  store i32 %2410, ptr %5, align 1
  %2411 = zext i32 %2352 to i64
  switch i64 %1168, label %2447 [
    i64 0, label %2412
    i64 1, label %2414
    i64 2, label %2416
    i64 3, label %2418
    i64 4, label %2420
    i64 5, label %2422
    i64 6, label %2425
    i64 7, label %2436
  ]

2412:                                             ; preds = %__block_stub_0.18.exit
  %2413 = add i32 %2352, %1164
  br label %Handler_0x1d90.exit.i85

2414:                                             ; preds = %__block_stub_0.18.exit
  %2415 = sub i32 %2352, %1164
  br label %Handler_0x1d90.exit.i85

2416:                                             ; preds = %__block_stub_0.18.exit
  %2417 = and i32 %2352, %1164
  br label %Handler_0x1d90.exit.i85

2418:                                             ; preds = %__block_stub_0.18.exit
  %2419 = or i32 %2352, %1164
  br label %Handler_0x1d90.exit.i85

2420:                                             ; preds = %__block_stub_0.18.exit
  %2421 = xor i32 %2352, %1164
  br label %Handler_0x1d90.exit.i85

2422:                                             ; preds = %__block_stub_0.18.exit
  %2423 = and i32 %2352, 65535
  %2424 = xor i32 %2423, 65535
  br label %Handler_0x1d90.exit.i85

2425:                                             ; preds = %__block_stub_0.18.exit
  %2426 = and i32 %1164, 15
  %2427 = trunc nuw nsw i32 %2426 to i8
  switch i8 %2427, label %2428 [
    i8 0, label %Handler_0x1d90.exit.i85
    i8 1, label %2433
  ]

2428:                                             ; preds = %2425
  %2429 = add nsw i32 %2426, -1
  %2430 = zext nneg i32 %2429 to i64
  %2431 = shl nuw nsw i64 %2411, %2430
  %2432 = trunc i64 %2431 to i32
  br label %2433

2433:                                             ; preds = %2428, %2425
  %2434 = phi i32 [ %2432, %2428 ], [ %2352, %2425 ]
  %2435 = shl i32 %2434, 1
  br label %Handler_0x1d90.exit.i85

2436:                                             ; preds = %__block_stub_0.18.exit
  %2437 = and i32 %1164, 15
  %2438 = trunc nuw nsw i32 %2437 to i8
  switch i8 %2438, label %2441 [
    i8 0, label %Handler_0x1d90.exit.i85
    i8 1, label %2439
  ]

2439:                                             ; preds = %2436
  %2440 = lshr i32 %2352, 1
  br label %Handler_0x1d90.exit.i85

2441:                                             ; preds = %2436
  %2442 = add nsw i32 %2437, -1
  %2443 = zext nneg i32 %2442 to i64
  %2444 = lshr i64 %2411, %2443
  %2445 = lshr i64 %2444, 1
  %2446 = trunc nuw nsw i64 %2445 to i32
  br label %Handler_0x1d90.exit.i85

2447:                                             ; preds = %__block_stub_0.18.exit
  unreachable

Handler_0x1d90.exit.i85:                          ; preds = %2441, %2439, %2436, %2433, %2425, %2422, %2420, %2418, %2416, %2414, %2412
  %2448 = phi i32 [ %2440, %2439 ], [ %2413, %2412 ], [ %2415, %2414 ], [ %2417, %2416 ], [ %2419, %2418 ], [ %2421, %2420 ], [ %2424, %2422 ], [ %2352, %2425 ], [ %2435, %2433 ], [ %2352, %2436 ], [ %2446, %2441 ]
  store i32 %2448, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %2449 = load i64, ptr %61, align 1
  %2450 = load i32, ptr %63, align 1
  %2451 = trunc i32 %2450 to i16
  %2452 = getelementptr inbounds nuw i8, ptr %4, i64 %2449
  store i16 %2451, ptr %2452, align 1
  store i32 0, ptr %67, align 1
  %2453 = load i16, ptr %414, align 1
  %2454 = zext i16 %2453 to i32
  store i32 %2454, ptr %122, align 1
  store i32 0, ptr %123, align 1
  store i32 %2359, ptr %404, align 1
  store i32 %1023, ptr %124, align 1
  %2455 = zext i32 %2401 to i64
  %2456 = load i64, ptr %405, align 1
  %2457 = add i64 %2456, -6368
  %2458 = tail call i64 @llvm.fshl.i64(i64 %2457, i64 %2457, i64 60)
  switch i64 %2458, label %2494 [
    i64 0, label %2459
    i64 1, label %2461
    i64 2, label %2463
    i64 3, label %2465
    i64 4, label %2467
    i64 5, label %2469
    i64 6, label %2472
    i64 7, label %2483
  ]

2459:                                             ; preds = %Handler_0x1d90.exit.i85
  %2460 = add i32 %2401, %2360
  br label %__block_stub_0.17.exit

2461:                                             ; preds = %Handler_0x1d90.exit.i85
  %2462 = sub i32 %2401, %2360
  br label %__block_stub_0.17.exit

2463:                                             ; preds = %Handler_0x1d90.exit.i85
  %2464 = and i32 %2401, %2360
  br label %__block_stub_0.17.exit

2465:                                             ; preds = %Handler_0x1d90.exit.i85
  %2466 = or i32 %2401, %2360
  br label %__block_stub_0.17.exit

2467:                                             ; preds = %Handler_0x1d90.exit.i85
  %2468 = xor i32 %2401, %2360
  br label %__block_stub_0.17.exit

2469:                                             ; preds = %Handler_0x1d90.exit.i85
  %2470 = and i32 %2401, 65535
  %2471 = xor i32 %2470, 65535
  br label %__block_stub_0.17.exit

2472:                                             ; preds = %Handler_0x1d90.exit.i85
  %2473 = and i32 %2360, 15
  %2474 = trunc nuw nsw i32 %2473 to i8
  switch i8 %2474, label %2475 [
    i8 0, label %__block_stub_0.17.exit
    i8 1, label %2480
  ]

2475:                                             ; preds = %2472
  %2476 = add nsw i32 %2473, -1
  %2477 = zext nneg i32 %2476 to i64
  %2478 = shl nuw nsw i64 %2455, %2477
  %2479 = trunc i64 %2478 to i32
  br label %2480

2480:                                             ; preds = %2475, %2472
  %2481 = phi i32 [ %2479, %2475 ], [ %2401, %2472 ]
  %2482 = shl i32 %2481, 1
  br label %__block_stub_0.17.exit

2483:                                             ; preds = %Handler_0x1d90.exit.i85
  %2484 = and i32 %2360, 15
  %2485 = trunc nuw nsw i32 %2484 to i8
  switch i8 %2485, label %2488 [
    i8 0, label %__block_stub_0.17.exit
    i8 1, label %2486
  ]

2486:                                             ; preds = %2483
  %2487 = lshr i32 %2401, 1
  br label %__block_stub_0.17.exit

2488:                                             ; preds = %2483
  %2489 = add nsw i32 %2484, -1
  %2490 = zext nneg i32 %2489 to i64
  %2491 = lshr i64 %2455, %2490
  %2492 = lshr i64 %2491, 1
  %2493 = trunc nuw nsw i64 %2492 to i32
  br label %__block_stub_0.17.exit

2494:                                             ; preds = %Handler_0x1d90.exit.i85
  unreachable

__block_stub_0.17.exit:                           ; preds = %2488, %2486, %2483, %2480, %2472, %2469, %2467, %2465, %2463, %2461, %2459
  %2495 = phi i32 [ %2487, %2486 ], [ %2460, %2459 ], [ %2462, %2461 ], [ %2464, %2463 ], [ %2466, %2465 ], [ %2468, %2467 ], [ %2471, %2469 ], [ %2401, %2472 ], [ %2482, %2480 ], [ %2401, %2483 ], [ %2493, %2488 ]
  store i32 %2495, ptr %129, align 1
  %2496 = and i32 %2402, 65535
  %2497 = icmp eq i32 %2496, 0
  %2498 = zext i1 %2497 to i8
  store i8 %2498, ptr %328, align 1
  store i8 %2405, ptr %333, align 1
  store i8 %2408, ptr %403, align 1
  store i32 %438, ptr %68, align 1
  store i16 %2353, ptr %410, align 1
  store i16 1, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 255, ptr inttoptr (i64 99656 to ptr), align 2
  store i16 2, ptr inttoptr (i64 99660 to ptr), align 2
  %2499 = load i64, ptr %0, align 1
  %2500 = getelementptr inbounds nuw i8, ptr %4, i64 %2499
  %2501 = load i16, ptr %2500, align 1
  %2502 = zext i16 %2501 to i32
  store i32 %2502, ptr %5, align 1
  store i32 2, ptr %6, align 1
  %2503 = load i32, ptr %7, align 1
  %2504 = zext i32 %2448 to i64
  %2505 = load i64, ptr %12, align 1
  %2506 = add i64 %2505, -6368
  %2507 = tail call i64 @llvm.fshl.i64(i64 %2506, i64 %2506, i64 60)
  switch i64 %2507, label %2543 [
    i64 0, label %2508
    i64 1, label %2510
    i64 2, label %2512
    i64 3, label %2514
    i64 4, label %2516
    i64 5, label %2518
    i64 6, label %2521
    i64 7, label %2532
  ]

2508:                                             ; preds = %__block_stub_0.17.exit
  %2509 = add i32 %2503, %2448
  br label %Handler_0x1a30.exit.i88

2510:                                             ; preds = %__block_stub_0.17.exit
  %2511 = sub i32 %2448, %2503
  br label %Handler_0x1a30.exit.i88

2512:                                             ; preds = %__block_stub_0.17.exit
  %2513 = and i32 %2503, %2448
  br label %Handler_0x1a30.exit.i88

2514:                                             ; preds = %__block_stub_0.17.exit
  %2515 = or i32 %2503, %2448
  br label %Handler_0x1a30.exit.i88

2516:                                             ; preds = %__block_stub_0.17.exit
  %2517 = xor i32 %2503, %2448
  br label %Handler_0x1a30.exit.i88

2518:                                             ; preds = %__block_stub_0.17.exit
  %2519 = and i32 %2448, 65535
  %2520 = xor i32 %2519, 65535
  br label %Handler_0x1a30.exit.i88

2521:                                             ; preds = %__block_stub_0.17.exit
  %2522 = and i32 %2503, 15
  %2523 = trunc nuw nsw i32 %2522 to i8
  switch i8 %2523, label %2524 [
    i8 0, label %Handler_0x1a30.exit.i88
    i8 1, label %2529
  ]

2524:                                             ; preds = %2521
  %2525 = add nsw i32 %2522, -1
  %2526 = zext nneg i32 %2525 to i64
  %2527 = shl nuw nsw i64 %2504, %2526
  %2528 = trunc i64 %2527 to i32
  br label %2529

2529:                                             ; preds = %2524, %2521
  %2530 = phi i32 [ %2528, %2524 ], [ %2448, %2521 ]
  %2531 = shl i32 %2530, 1
  br label %Handler_0x1a30.exit.i88

2532:                                             ; preds = %__block_stub_0.17.exit
  %2533 = and i32 %2503, 15
  %2534 = trunc nuw nsw i32 %2533 to i8
  switch i8 %2534, label %2537 [
    i8 0, label %Handler_0x1a30.exit.i88
    i8 1, label %2535
  ]

2535:                                             ; preds = %2532
  %2536 = lshr i32 %2448, 1
  br label %Handler_0x1a30.exit.i88

2537:                                             ; preds = %2532
  %2538 = add nsw i32 %2533, -1
  %2539 = zext nneg i32 %2538 to i64
  %2540 = lshr i64 %2504, %2539
  %2541 = lshr i64 %2540, 1
  %2542 = trunc nuw nsw i64 %2541 to i32
  br label %Handler_0x1a30.exit.i88

2543:                                             ; preds = %__block_stub_0.17.exit
  unreachable

Handler_0x1a30.exit.i88:                          ; preds = %2537, %2535, %2532, %2529, %2521, %2518, %2516, %2514, %2512, %2510, %2508
  %2544 = phi i32 [ %2536, %2535 ], [ %2509, %2508 ], [ %2511, %2510 ], [ %2513, %2512 ], [ %2515, %2514 ], [ %2517, %2516 ], [ %2520, %2518 ], [ %2448, %2521 ], [ %2531, %2529 ], [ %2448, %2532 ], [ %2542, %2537 ]
  store i32 %2544, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %2545 = load i32, ptr %56, align 1
  %2546 = load i32, ptr %58, align 1
  %2547 = icmp ugt i32 %2545, %2546
  br i1 %2547, label %inst_0x1dba.i.i90, label %__block_stub_0.15.exit

inst_0x1dba.i.i90:                                ; preds = %Handler_0x1a30.exit.i88
  tail call void @exit(i32 1) #5
  unreachable

__block_stub_0.15.exit:                           ; preds = %Handler_0x1a30.exit.i88
  %2548 = load i64, ptr %61, align 1
  %2549 = load i32, ptr %63, align 1
  %2550 = trunc i32 %2549 to i16
  %2551 = getelementptr inbounds nuw i8, ptr %4, i64 %2548
  store i16 %2550, ptr %2551, align 1
  store i32 %2201, ptr %122, align 1
  store i16 %2353, ptr %415, align 1
  store i16 29, ptr inttoptr (i64 99664 to ptr), align 2
  %2552 = load i16, ptr %2500, align 1
  %2553 = zext i16 %2552 to i32
  store i32 %2553, ptr %5, align 1
  store i32 2, ptr %6, align 1
  %2554 = zext i32 %2544 to i64
  switch i64 %2507, label %2590 [
    i64 0, label %2555
    i64 1, label %2557
    i64 2, label %2559
    i64 3, label %2561
    i64 4, label %2563
    i64 5, label %2565
    i64 6, label %2568
    i64 7, label %2579
  ]

2555:                                             ; preds = %__block_stub_0.15.exit
  %2556 = add i32 %2544, %2503
  br label %Handler_0x1d90.exit.i92

2557:                                             ; preds = %__block_stub_0.15.exit
  %2558 = sub i32 %2544, %2503
  br label %Handler_0x1d90.exit.i92

2559:                                             ; preds = %__block_stub_0.15.exit
  %2560 = and i32 %2544, %2503
  br label %Handler_0x1d90.exit.i92

2561:                                             ; preds = %__block_stub_0.15.exit
  %2562 = or i32 %2544, %2503
  br label %Handler_0x1d90.exit.i92

2563:                                             ; preds = %__block_stub_0.15.exit
  %2564 = xor i32 %2544, %2503
  br label %Handler_0x1d90.exit.i92

2565:                                             ; preds = %__block_stub_0.15.exit
  %2566 = and i32 %2544, 65535
  %2567 = xor i32 %2566, 65535
  br label %Handler_0x1d90.exit.i92

2568:                                             ; preds = %__block_stub_0.15.exit
  %2569 = and i32 %2503, 15
  %2570 = trunc nuw nsw i32 %2569 to i8
  switch i8 %2570, label %2571 [
    i8 0, label %Handler_0x1d90.exit.i92
    i8 1, label %2576
  ]

2571:                                             ; preds = %2568
  %2572 = add nsw i32 %2569, -1
  %2573 = zext nneg i32 %2572 to i64
  %2574 = shl nuw nsw i64 %2554, %2573
  %2575 = trunc i64 %2574 to i32
  br label %2576

2576:                                             ; preds = %2571, %2568
  %2577 = phi i32 [ %2575, %2571 ], [ %2544, %2568 ]
  %2578 = shl i32 %2577, 1
  br label %Handler_0x1d90.exit.i92

2579:                                             ; preds = %__block_stub_0.15.exit
  %2580 = and i32 %2503, 15
  %2581 = trunc nuw nsw i32 %2580 to i8
  switch i8 %2581, label %2584 [
    i8 0, label %Handler_0x1d90.exit.i92
    i8 1, label %2582
  ]

2582:                                             ; preds = %2579
  %2583 = lshr i32 %2544, 1
  br label %Handler_0x1d90.exit.i92

2584:                                             ; preds = %2579
  %2585 = add nsw i32 %2580, -1
  %2586 = zext nneg i32 %2585 to i64
  %2587 = lshr i64 %2554, %2586
  %2588 = lshr i64 %2587, 1
  %2589 = trunc nuw nsw i64 %2588 to i32
  br label %Handler_0x1d90.exit.i92

2590:                                             ; preds = %__block_stub_0.15.exit
  unreachable

Handler_0x1d90.exit.i92:                          ; preds = %2584, %2582, %2579, %2576, %2568, %2565, %2563, %2561, %2559, %2557, %2555
  %2591 = phi i32 [ %2583, %2582 ], [ %2556, %2555 ], [ %2558, %2557 ], [ %2560, %2559 ], [ %2562, %2561 ], [ %2564, %2563 ], [ %2567, %2565 ], [ %2544, %2568 ], [ %2578, %2576 ], [ %2544, %2579 ], [ %2589, %2584 ]
  store i32 %2591, ptr %9, align 1
  store i32 %442, ptr %53, align 1
  %2592 = load i64, ptr %61, align 1
  %2593 = load i32, ptr %63, align 1
  %2594 = trunc i32 %2593 to i16
  %2595 = getelementptr inbounds nuw i8, ptr %4, i64 %2592
  store i16 %2594, ptr %2595, align 1
  store i32 1, ptr %67, align 1
  store i32 %438, ptr %68, align 1
  %2596 = load i64, ptr %416, align 1
  switch i64 %2596, label %2677 [
    i64 6592, label %2597
    i64 7120, label %2598
    i64 7104, label %2607
    i64 7184, label %2613
  ]

2597:                                             ; preds = %Handler_0x1d90.exit.i92
  store i8 0, ptr %430, align 1
  br label %__block_stub_0.24.exit

2598:                                             ; preds = %Handler_0x1d90.exit.i92
  %2599 = load i64, ptr %426, align 1
  %2600 = inttoptr i64 %2599 to ptr
  %2601 = tail call i32 @fflush(ptr %2600)
  %2602 = load i64, ptr %429, align 1
  %2603 = inttoptr i64 %2602 to ptr
  %2604 = tail call i32 @getc(ptr %2603)
  %2605 = icmp eq i32 %2604, -1
  %2606 = select i1 %2605, i32 65535, i32 %2604
  store i32 %2606, ptr %417, align 1
  br label %__block_stub_0.24.exit

2607:                                             ; preds = %Handler_0x1d90.exit.i92
  %2608 = load i8, ptr %417, align 1
  %2609 = load i64, ptr %426, align 1
  %2610 = zext i8 %2608 to i32
  %2611 = inttoptr i64 %2609 to ptr
  %2612 = tail call i32 @putc(i32 %2610, ptr %2611)
  br label %__block_stub_0.24.exit

2613:                                             ; preds = %Handler_0x1d90.exit.i92
  %2614 = load i32, ptr %417, align 1
  %2615 = icmp ugt i32 %2614, 3
  br i1 %2615, label %inst_0x1c22.i.i.i, label %inst_0x1c1e.i.i.i

inst_0x1c1e.i.i.i:                                ; preds = %2613
  %2616 = shl nuw nsw i32 %2614, 3
  %2617 = zext nneg i32 %2616 to i64
  %2618 = getelementptr inbounds nuw i8, ptr %4, i64 %2617
  %2619 = getelementptr inbounds nuw i8, ptr %2618, i64 32000
  %2620 = load i64, ptr %2619, align 1
  %2621 = load i16, ptr %418, align 1
  switch i64 %2620, label %2676 [
    i64 7520, label %2622
    i64 7472, label %2629
    i64 7392, label %2636
    i64 7216, label %2650
  ]

2622:                                             ; preds = %inst_0x1c1e.i.i.i
  %2623 = icmp ugt i16 %2621, 1023
  br i1 %2623, label %inst_0x1d81.i.i.i.i, label %sub_0x1d60.33.exit.i.i.i

inst_0x1d81.i.i.i.i:                              ; preds = %2622
  tail call void @exit(i32 1) #5
  unreachable

sub_0x1d60.33.exit.i.i.i:                         ; preds = %2622
  %2624 = shl nuw nsw i16 %2621, 1
  %2625 = add nuw nsw i16 %2624, -15680
  %2626 = zext i16 %2625 to i64
  %2627 = getelementptr inbounds nuw i8, ptr %4, i64 %2626
  %2628 = load i16, ptr %2627, align 1
  store i16 %2628, ptr %428, align 1
  br label %__block_stub_0.24.exit

2629:                                             ; preds = %inst_0x1c1e.i.i.i
  %2630 = icmp ugt i16 %2621, 1023
  br i1 %2630, label %inst_0x1d51.i.i.i.i, label %sub_0x1d30.34.exit.i.i.i

inst_0x1d51.i.i.i.i:                              ; preds = %2629
  tail call void @exit(i32 1) #5
  unreachable

sub_0x1d30.34.exit.i.i.i:                         ; preds = %2629
  %2631 = load i16, ptr %425, align 1
  %2632 = shl nuw nsw i16 %2621, 1
  %2633 = add nuw nsw i16 %2632, -15680
  %2634 = zext i16 %2633 to i64
  %2635 = getelementptr inbounds nuw i8, ptr %4, i64 %2634
  store i16 %2631, ptr %2635, align 1
  br label %__block_stub_0.24.exit

2636:                                             ; preds = %inst_0x1c1e.i.i.i
  %2637 = load i16, ptr %425, align 1
  %2638 = zext i16 %2637 to i32
  %2639 = zext i16 %2621 to i32
  %2640 = add nuw nsw i32 %2638, %2639
  %2641 = icmp samesign ult i32 %2640, 2049
  br i1 %2641, label %sub_0x1ce0.35.exit.i.i.i, label %inst_0x1d28.i.i.i.i

inst_0x1d28.i.i.i.i:                              ; preds = %2636
  tail call void @exit(i32 1) #5
  unreachable

sub_0x1ce0.35.exit.i.i.i:                         ; preds = %2636
  %2642 = zext i16 %2637 to i64
  %2643 = zext i16 %2621 to i64
  %2644 = load i64, ptr %426, align 1
  %2645 = add nuw nsw i64 %2643, 52480
  %2646 = inttoptr i64 %2645 to ptr
  %2647 = inttoptr i64 %2644 to ptr
  %2648 = tail call i64 @fwrite(ptr nonnull %2646, i64 1, i64 %2642, ptr %2647)
  %2649 = trunc i64 %2648 to i16
  store i16 %2649, ptr %427, align 1
  br label %__block_stub_0.24.exit

2650:                                             ; preds = %inst_0x1c1e.i.i.i
  %2651 = icmp ugt i16 %2621, 2047
  br i1 %2651, label %inst_0x1cce.i.i.i.i, label %inst_0x1c6b.i.i.i.i

inst_0x1cce.i.i.i.i:                              ; preds = %2650
  tail call void @exit(i32 1) #5
  unreachable

inst_0x1c6b.i.i.i.i:                              ; preds = %2650
  %2652 = add nuw nsw i16 %2621, -13056
  %2653 = zext i16 %2652 to i64
  %2654 = sub nuw nsw i16 2048, %2621
  %2655 = zext nneg i16 %2654 to i64
  %2656 = inttoptr i64 %2653 to ptr
  %2657 = tail call ptr @memchr(ptr nonnull %2656, i32 0, i64 %2655)
  %2658 = icmp eq ptr %2657, null
  br i1 %2658, label %inst_0x1cce1.i.i.i.i, label %inst_0x1c82.i.i.i.i

inst_0x1cce1.i.i.i.i:                             ; preds = %inst_0x1c6b.i.i.i.i
  tail call void @exit(i32 1) #5
  unreachable

inst_0x1c82.i.i.i.i:                              ; preds = %inst_0x1c6b.i.i.i.i
  %2659 = load i16, ptr %419, align 1
  %2660 = load i16, ptr %420, align 1
  %2661 = zext i16 %2660 to i32
  %2662 = zext i16 %2659 to i32
  %2663 = add nuw nsw i32 %2661, %2662
  %2664 = icmp samesign ult i32 %2663, 2049
  br i1 %2664, label %inst_0x1c99.i.i.i.i, label %inst_0x1cce2.i.i.i.i

inst_0x1cce2.i.i.i.i:                             ; preds = %inst_0x1c82.i.i.i.i
  tail call void @exit(i32 1) #5
  unreachable

inst_0x1c99.i.i.i.i:                              ; preds = %inst_0x1c82.i.i.i.i
  %2665 = tail call ptr @fopen(ptr nonnull %2656, ptr nonnull inttoptr (i64 9196 to ptr))
  %2666 = icmp eq ptr %2665, null
  br i1 %2666, label %inst_0x1cdf.i.i.i.i, label %inst_0x1040.i.i.i.i

inst_0x1040.i.i.i.i:                              ; preds = %inst_0x1c99.i.i.i.i
  %2667 = load i16, ptr %421, align 1
  %2668 = zext i16 %2667 to i64
  %2669 = load i16, ptr %422, align 1
  %2670 = zext i16 %2669 to i64
  %2671 = add nuw nsw i64 %2668, 52480
  %2672 = inttoptr i64 %2671 to ptr
  %2673 = tail call i64 @fread(ptr nonnull %2672, i64 1, i64 %2670, ptr nonnull %2665)
  %2674 = trunc i64 %2673 to i16
  store i16 %2674, ptr %423, align 1
  %2675 = tail call i32 @fclose(ptr nonnull %2665)
  br label %__block_stub_0.24.exit

inst_0x1cdf.i.i.i.i:                              ; preds = %inst_0x1c99.i.i.i.i
  store i16 0, ptr %424, align 1
  br label %__block_stub_0.24.exit

2676:                                             ; preds = %inst_0x1c1e.i.i.i
  unreachable

inst_0x1c22.i.i.i:                                ; preds = %2613
  tail call void @exit(i32 1) #5
  unreachable

2677:                                             ; preds = %Handler_0x1d90.exit.i92
  unreachable

__block_stub_0.24.exit:                           ; preds = %inst_0x1cdf.i.i.i.i, %inst_0x1040.i.i.i.i, %sub_0x1ce0.35.exit.i.i.i, %sub_0x1d30.34.exit.i.i.i, %sub_0x1d60.33.exit.i.i.i, %2607, %2598, %2597
  %2678 = load i64, ptr %0, align 1
  %2679 = getelementptr inbounds nuw i8, ptr %4, i64 %2678
  %2680 = load i16, ptr %2679, align 1
  %2681 = zext i16 %2680 to i32
  store i32 %2681, ptr %5, align 1
  store i32 4, ptr %6, align 1
  %2682 = load i32, ptr %7, align 1
  %2683 = load i32, ptr %9, align 1
  %2684 = zext i32 %2683 to i64
  %2685 = load i64, ptr %12, align 1
  %2686 = add i64 %2685, -6368
  %2687 = tail call i64 @llvm.fshl.i64(i64 %2686, i64 %2686, i64 60)
  switch i64 %2687, label %2723 [
    i64 0, label %2688
    i64 1, label %2690
    i64 2, label %2692
    i64 3, label %2694
    i64 4, label %2696
    i64 5, label %2698
    i64 6, label %2701
    i64 7, label %2712
  ]

2688:                                             ; preds = %__block_stub_0.24.exit
  %2689 = add i32 %2683, %2682
  br label %Handler_0x1a30.exit.i94

2690:                                             ; preds = %__block_stub_0.24.exit
  %2691 = sub i32 %2683, %2682
  br label %Handler_0x1a30.exit.i94

2692:                                             ; preds = %__block_stub_0.24.exit
  %2693 = and i32 %2683, %2682
  br label %Handler_0x1a30.exit.i94

2694:                                             ; preds = %__block_stub_0.24.exit
  %2695 = or i32 %2683, %2682
  br label %Handler_0x1a30.exit.i94

2696:                                             ; preds = %__block_stub_0.24.exit
  %2697 = xor i32 %2683, %2682
  br label %Handler_0x1a30.exit.i94

2698:                                             ; preds = %__block_stub_0.24.exit
  %2699 = and i32 %2683, 65535
  %2700 = xor i32 %2699, 65535
  br label %Handler_0x1a30.exit.i94

2701:                                             ; preds = %__block_stub_0.24.exit
  %2702 = and i32 %2682, 15
  %2703 = trunc nuw nsw i32 %2702 to i8
  switch i8 %2703, label %2704 [
    i8 0, label %Handler_0x1a30.exit.i94
    i8 1, label %2709
  ]

2704:                                             ; preds = %2701
  %2705 = add nsw i32 %2702, -1
  %2706 = zext nneg i32 %2705 to i64
  %2707 = shl nuw nsw i64 %2684, %2706
  %2708 = trunc i64 %2707 to i32
  br label %2709

2709:                                             ; preds = %2704, %2701
  %2710 = phi i32 [ %2708, %2704 ], [ %2683, %2701 ]
  %2711 = shl i32 %2710, 1
  br label %Handler_0x1a30.exit.i94

2712:                                             ; preds = %__block_stub_0.24.exit
  %2713 = and i32 %2682, 15
  %2714 = trunc nuw nsw i32 %2713 to i8
  switch i8 %2714, label %2717 [
    i8 0, label %Handler_0x1a30.exit.i94
    i8 1, label %2715
  ]

2715:                                             ; preds = %2712
  %2716 = lshr i32 %2683, 1
  br label %Handler_0x1a30.exit.i94

2717:                                             ; preds = %2712
  %2718 = add nsw i32 %2713, -1
  %2719 = zext nneg i32 %2718 to i64
  %2720 = lshr i64 %2684, %2719
  %2721 = lshr i64 %2720, 1
  %2722 = trunc nuw nsw i64 %2721 to i32
  br label %Handler_0x1a30.exit.i94

2723:                                             ; preds = %__block_stub_0.24.exit
  unreachable

Handler_0x1a30.exit.i94:                          ; preds = %2717, %2715, %2712, %2709, %2701, %2698, %2696, %2694, %2692, %2690, %2688
  %2724 = phi i32 [ %2716, %2715 ], [ %2689, %2688 ], [ %2691, %2690 ], [ %2693, %2692 ], [ %2695, %2694 ], [ %2697, %2696 ], [ %2700, %2698 ], [ %2683, %2701 ], [ %2711, %2709 ], [ %2683, %2712 ], [ %2722, %2717 ]
  store i32 %2724, ptr %9, align 1
  %2725 = load i32, ptr %53, align 1
  %2726 = and i32 %2725, 255
  store i32 %2726, ptr %53, align 1
  %2727 = load i32, ptr %56, align 1
  %2728 = load i32, ptr %58, align 1
  %2729 = icmp ugt i32 %2727, %2728
  br i1 %2729, label %inst_0x1dba.i.i97, label %Handler_0x1d90.exit.i95

inst_0x1dba.i.i97:                                ; preds = %Handler_0x1a30.exit.i94
  tail call void @exit(i32 1) #5
  unreachable

Handler_0x1d90.exit.i95:                          ; preds = %Handler_0x1a30.exit.i94
  %2730 = load i64, ptr %61, align 1
  %2731 = load i32, ptr %63, align 1
  %2732 = trunc i32 %2731 to i16
  %2733 = getelementptr inbounds nuw i8, ptr %4, i64 %2730
  store i16 %2732, ptr %2733, align 1
  %2734 = load i16, ptr %409, align 1
  %2735 = zext i16 %2734 to i32
  %2736 = load i32, ptr %68, align 1
  %2737 = load i32, ptr %124, align 1
  %2738 = and i32 %2737, 255
  %2739 = load i32, ptr %127, align 1
  %2740 = load i32, ptr %129, align 1
  %2741 = zext i32 %2740 to i64
  switch i64 %2687, label %2777 [
    i64 0, label %2742
    i64 1, label %2744
    i64 2, label %2746
    i64 3, label %2748
    i64 4, label %2750
    i64 5, label %2752
    i64 6, label %2755
    i64 7, label %2766
  ]

2742:                                             ; preds = %Handler_0x1d90.exit.i95
  %2743 = add i32 %2740, %2739
  br label %__block_stub_0.13.exit

2744:                                             ; preds = %Handler_0x1d90.exit.i95
  %2745 = sub i32 %2740, %2739
  br label %__block_stub_0.13.exit

2746:                                             ; preds = %Handler_0x1d90.exit.i95
  %2747 = and i32 %2740, %2739
  br label %__block_stub_0.13.exit

2748:                                             ; preds = %Handler_0x1d90.exit.i95
  %2749 = or i32 %2740, %2739
  br label %__block_stub_0.13.exit

2750:                                             ; preds = %Handler_0x1d90.exit.i95
  %2751 = xor i32 %2740, %2739
  br label %__block_stub_0.13.exit

2752:                                             ; preds = %Handler_0x1d90.exit.i95
  %2753 = and i32 %2740, 65535
  %2754 = xor i32 %2753, 65535
  br label %__block_stub_0.13.exit

2755:                                             ; preds = %Handler_0x1d90.exit.i95
  %2756 = and i32 %2739, 15
  %2757 = trunc nuw nsw i32 %2756 to i8
  switch i8 %2757, label %2758 [
    i8 0, label %__block_stub_0.13.exit
    i8 1, label %2763
  ]

2758:                                             ; preds = %2755
  %2759 = add nsw i32 %2756, -1
  %2760 = zext nneg i32 %2759 to i64
  %2761 = shl nuw nsw i64 %2741, %2760
  %2762 = trunc i64 %2761 to i32
  br label %2763

2763:                                             ; preds = %2758, %2755
  %2764 = phi i32 [ %2762, %2758 ], [ %2740, %2755 ]
  %2765 = shl i32 %2764, 1
  br label %__block_stub_0.13.exit

2766:                                             ; preds = %Handler_0x1d90.exit.i95
  %2767 = and i32 %2739, 15
  %2768 = trunc nuw nsw i32 %2767 to i8
  switch i8 %2768, label %2771 [
    i8 0, label %__block_stub_0.13.exit
    i8 1, label %2769
  ]

2769:                                             ; preds = %2766
  %2770 = lshr i32 %2740, 1
  br label %__block_stub_0.13.exit

2771:                                             ; preds = %2766
  %2772 = add nsw i32 %2767, -1
  %2773 = zext nneg i32 %2772 to i64
  %2774 = lshr i64 %2741, %2773
  %2775 = lshr i64 %2774, 1
  %2776 = trunc nuw nsw i64 %2775 to i32
  br label %__block_stub_0.13.exit

2777:                                             ; preds = %Handler_0x1d90.exit.i95
  unreachable

__block_stub_0.13.exit:                           ; preds = %2771, %2769, %2766, %2763, %2755, %2752, %2750, %2748, %2746, %2744, %2742
  %2778 = phi i32 [ %2770, %2769 ], [ %2743, %2742 ], [ %2745, %2744 ], [ %2747, %2746 ], [ %2749, %2748 ], [ %2751, %2750 ], [ %2754, %2752 ], [ %2740, %2755 ], [ %2765, %2763 ], [ %2740, %2766 ], [ %2776, %2771 ]
  %2779 = and i32 %2736, 255
  %2780 = load i32, ptr %402, align 1
  %2781 = lshr i32 %2780, 15
  %2782 = trunc i32 %2781 to i8
  %2783 = and i8 %2782, 1
  %2784 = lshr i32 %2780, 16
  %2785 = trunc i32 %2784 to i8
  %2786 = and i8 %2785, 1
  %2787 = load i32, ptr %71, align 1
  %2788 = trunc i32 %2787 to i16
  store i16 %2788, ptr %382, align 1
  %2789 = load i16, ptr %2679, align 1
  %2790 = zext i16 %2789 to i32
  store i32 %2790, ptr %5, align 1
  store i32 4, ptr %6, align 1
  %2791 = zext i32 %2724 to i64
  switch i64 %2687, label %2827 [
    i64 0, label %2792
    i64 1, label %2794
    i64 2, label %2796
    i64 3, label %2798
    i64 4, label %2800
    i64 5, label %2802
    i64 6, label %2805
    i64 7, label %2816
  ]

2792:                                             ; preds = %__block_stub_0.13.exit
  %2793 = add i32 %2724, %2682
  br label %Handler_0x1d90.exit.i99

2794:                                             ; preds = %__block_stub_0.13.exit
  %2795 = sub i32 %2724, %2682
  br label %Handler_0x1d90.exit.i99

2796:                                             ; preds = %__block_stub_0.13.exit
  %2797 = and i32 %2724, %2682
  br label %Handler_0x1d90.exit.i99

2798:                                             ; preds = %__block_stub_0.13.exit
  %2799 = or i32 %2724, %2682
  br label %Handler_0x1d90.exit.i99

2800:                                             ; preds = %__block_stub_0.13.exit
  %2801 = xor i32 %2724, %2682
  br label %Handler_0x1d90.exit.i99

2802:                                             ; preds = %__block_stub_0.13.exit
  %2803 = and i32 %2724, 65535
  %2804 = xor i32 %2803, 65535
  br label %Handler_0x1d90.exit.i99

2805:                                             ; preds = %__block_stub_0.13.exit
  %2806 = and i32 %2682, 15
  %2807 = trunc nuw nsw i32 %2806 to i8
  switch i8 %2807, label %2808 [
    i8 0, label %Handler_0x1d90.exit.i99
    i8 1, label %2813
  ]

2808:                                             ; preds = %2805
  %2809 = add nsw i32 %2806, -1
  %2810 = zext nneg i32 %2809 to i64
  %2811 = shl nuw nsw i64 %2791, %2810
  %2812 = trunc i64 %2811 to i32
  br label %2813

2813:                                             ; preds = %2808, %2805
  %2814 = phi i32 [ %2812, %2808 ], [ %2724, %2805 ]
  %2815 = shl i32 %2814, 1
  br label %Handler_0x1d90.exit.i99

2816:                                             ; preds = %__block_stub_0.13.exit
  %2817 = and i32 %2682, 15
  %2818 = trunc nuw nsw i32 %2817 to i8
  switch i8 %2818, label %2821 [
    i8 0, label %Handler_0x1d90.exit.i99
    i8 1, label %2819
  ]

2819:                                             ; preds = %2816
  %2820 = lshr i32 %2724, 1
  br label %Handler_0x1d90.exit.i99

2821:                                             ; preds = %2816
  %2822 = add nsw i32 %2817, -1
  %2823 = zext nneg i32 %2822 to i64
  %2824 = lshr i64 %2791, %2823
  %2825 = lshr i64 %2824, 1
  %2826 = trunc nuw nsw i64 %2825 to i32
  br label %Handler_0x1d90.exit.i99

2827:                                             ; preds = %__block_stub_0.13.exit
  unreachable

Handler_0x1d90.exit.i99:                          ; preds = %2821, %2819, %2816, %2813, %2805, %2802, %2800, %2798, %2796, %2794, %2792
  %2828 = phi i32 [ %2820, %2819 ], [ %2793, %2792 ], [ %2795, %2794 ], [ %2797, %2796 ], [ %2799, %2798 ], [ %2801, %2800 ], [ %2804, %2802 ], [ %2724, %2805 ], [ %2815, %2813 ], [ %2724, %2816 ], [ %2826, %2821 ]
  store i32 %2828, ptr %9, align 1
  store i32 %2726, ptr %53, align 1
  %2829 = load i64, ptr %61, align 1
  %2830 = load i32, ptr %63, align 1
  %2831 = trunc i32 %2830 to i16
  %2832 = getelementptr inbounds nuw i8, ptr %4, i64 %2829
  store i16 %2831, ptr %2832, align 1
  store i32 0, ptr %67, align 1
  store i32 %2735, ptr %122, align 1
  store i32 217, ptr %123, align 1
  store i32 %2738, ptr %124, align 1
  %2833 = zext i32 %2778 to i64
  %2834 = load i64, ptr %387, align 1
  %2835 = add i64 %2834, -6368
  %2836 = tail call i64 @llvm.fshl.i64(i64 %2835, i64 %2835, i64 60)
  switch i64 %2836, label %2872 [
    i64 0, label %2837
    i64 1, label %2839
    i64 2, label %2841
    i64 3, label %2843
    i64 4, label %2845
    i64 5, label %2847
    i64 6, label %2850
    i64 7, label %2861
  ]

2837:                                             ; preds = %Handler_0x1d90.exit.i99
  %2838 = add i32 %2778, %2739
  br label %__block_stub_0.9.exit

2839:                                             ; preds = %Handler_0x1d90.exit.i99
  %2840 = sub i32 %2778, %2739
  br label %__block_stub_0.9.exit

2841:                                             ; preds = %Handler_0x1d90.exit.i99
  %2842 = and i32 %2778, %2739
  br label %__block_stub_0.9.exit

2843:                                             ; preds = %Handler_0x1d90.exit.i99
  %2844 = or i32 %2778, %2739
  br label %__block_stub_0.9.exit

2845:                                             ; preds = %Handler_0x1d90.exit.i99
  %2846 = xor i32 %2778, %2739
  br label %__block_stub_0.9.exit

2847:                                             ; preds = %Handler_0x1d90.exit.i99
  %2848 = and i32 %2778, 65535
  %2849 = xor i32 %2848, 65535
  br label %__block_stub_0.9.exit

2850:                                             ; preds = %Handler_0x1d90.exit.i99
  %2851 = and i32 %2739, 15
  %2852 = trunc nuw nsw i32 %2851 to i8
  switch i8 %2852, label %2853 [
    i8 0, label %__block_stub_0.9.exit
    i8 1, label %2858
  ]

2853:                                             ; preds = %2850
  %2854 = add nsw i32 %2851, -1
  %2855 = zext nneg i32 %2854 to i64
  %2856 = shl nuw nsw i64 %2833, %2855
  %2857 = trunc i64 %2856 to i32
  br label %2858

2858:                                             ; preds = %2853, %2850
  %2859 = phi i32 [ %2857, %2853 ], [ %2778, %2850 ]
  %2860 = shl i32 %2859, 1
  br label %__block_stub_0.9.exit

2861:                                             ; preds = %Handler_0x1d90.exit.i99
  %2862 = and i32 %2739, 15
  %2863 = trunc nuw nsw i32 %2862 to i8
  switch i8 %2863, label %2866 [
    i8 0, label %__block_stub_0.9.exit
    i8 1, label %2864
  ]

2864:                                             ; preds = %2861
  %2865 = lshr i32 %2778, 1
  br label %__block_stub_0.9.exit

2866:                                             ; preds = %2861
  %2867 = add nsw i32 %2862, -1
  %2868 = zext nneg i32 %2867 to i64
  %2869 = lshr i64 %2833, %2868
  %2870 = lshr i64 %2869, 1
  %2871 = trunc nuw nsw i64 %2870 to i32
  br label %__block_stub_0.9.exit

2872:                                             ; preds = %Handler_0x1d90.exit.i99
  unreachable

__block_stub_0.9.exit:                            ; preds = %2866, %2864, %2861, %2858, %2850, %2847, %2845, %2843, %2841, %2839, %2837
  %2873 = phi i32 [ %2865, %2864 ], [ %2838, %2837 ], [ %2840, %2839 ], [ %2842, %2841 ], [ %2844, %2843 ], [ %2846, %2845 ], [ %2849, %2847 ], [ %2778, %2850 ], [ %2860, %2858 ], [ %2778, %2861 ], [ %2871, %2866 ]
  store i32 %2873, ptr %129, align 1
  %2874 = and i32 %2780, 65535
  %2875 = icmp eq i32 %2874, 0
  %2876 = zext i1 %2875 to i8
  store i8 %2876, ptr %328, align 1
  store i8 %2783, ptr %333, align 1
  store i8 %2786, ptr %403, align 1
  store i32 %2779, ptr %68, align 1
  store i16 7, ptr inttoptr (i64 99648 to ptr), align 2
  store i16 7, ptr inttoptr (i64 99652 to ptr), align 2
  store i16 226, ptr inttoptr (i64 99656 to ptr), align 2
  store i16 3, ptr inttoptr (i64 99660 to ptr), align 2
  store i16 39, ptr inttoptr (i64 99664 to ptr), align 2
  %2877 = load i16, ptr %2679, align 1
  %2878 = zext i16 %2877 to i32
  store i32 %2878, ptr %5, align 1
  %2879 = zext i32 %2828 to i64
  switch i64 %2687, label %2915 [
    i64 0, label %2880
    i64 1, label %2882
    i64 2, label %2884
    i64 3, label %2886
    i64 4, label %2888
    i64 5, label %2890
    i64 6, label %2893
    i64 7, label %2904
  ]

2880:                                             ; preds = %__block_stub_0.9.exit
  %2881 = add i32 %2828, %2682
  br label %Handler_0x1d90.exit.i103

2882:                                             ; preds = %__block_stub_0.9.exit
  %2883 = sub i32 %2828, %2682
  br label %Handler_0x1d90.exit.i103

2884:                                             ; preds = %__block_stub_0.9.exit
  %2885 = and i32 %2828, %2682
  br label %Handler_0x1d90.exit.i103

2886:                                             ; preds = %__block_stub_0.9.exit
  %2887 = or i32 %2828, %2682
  br label %Handler_0x1d90.exit.i103

2888:                                             ; preds = %__block_stub_0.9.exit
  %2889 = xor i32 %2828, %2682
  br label %Handler_0x1d90.exit.i103

2890:                                             ; preds = %__block_stub_0.9.exit
  %2891 = and i32 %2828, 65535
  %2892 = xor i32 %2891, 65535
  br label %Handler_0x1d90.exit.i103

2893:                                             ; preds = %__block_stub_0.9.exit
  %2894 = and i32 %2682, 15
  %2895 = trunc nuw nsw i32 %2894 to i8
  switch i8 %2895, label %2896 [
    i8 0, label %Handler_0x1d90.exit.i103
    i8 1, label %2901
  ]

2896:                                             ; preds = %2893
  %2897 = add nsw i32 %2894, -1
  %2898 = zext nneg i32 %2897 to i64
  %2899 = shl nuw nsw i64 %2879, %2898
  %2900 = trunc i64 %2899 to i32
  br label %2901

2901:                                             ; preds = %2896, %2893
  %2902 = phi i32 [ %2900, %2896 ], [ %2828, %2893 ]
  %2903 = shl i32 %2902, 1
  br label %Handler_0x1d90.exit.i103

2904:                                             ; preds = %__block_stub_0.9.exit
  %2905 = and i32 %2682, 15
  %2906 = trunc nuw nsw i32 %2905 to i8
  switch i8 %2906, label %2909 [
    i8 0, label %Handler_0x1d90.exit.i103
    i8 1, label %2907
  ]

2907:                                             ; preds = %2904
  %2908 = lshr i32 %2828, 1
  br label %Handler_0x1d90.exit.i103

2909:                                             ; preds = %2904
  %2910 = add nsw i32 %2905, -1
  %2911 = zext nneg i32 %2910 to i64
  %2912 = lshr i64 %2879, %2911
  %2913 = lshr i64 %2912, 1
  %2914 = trunc nuw nsw i64 %2913 to i32
  br label %Handler_0x1d90.exit.i103

2915:                                             ; preds = %__block_stub_0.9.exit
  unreachable

Handler_0x1d90.exit.i103:                         ; preds = %2909, %2907, %2904, %2901, %2893, %2890, %2888, %2886, %2884, %2882, %2880
  %2916 = phi i32 [ %2908, %2907 ], [ %2881, %2880 ], [ %2883, %2882 ], [ %2885, %2884 ], [ %2887, %2886 ], [ %2889, %2888 ], [ %2892, %2890 ], [ %2828, %2893 ], [ %2903, %2901 ], [ %2828, %2904 ], [ %2914, %2909 ]
  %2917 = load i64, ptr %61, align 1
  %2918 = load i32, ptr %63, align 1
  %2919 = trunc i32 %2918 to i16
  %2920 = getelementptr inbounds nuw i8, ptr %4, i64 %2917
  store i16 %2919, ptr %2920, align 1
  %2921 = load i64, ptr %431, align 1
  %2922 = add i64 %2921, -6496
  %2923 = tail call i64 @llvm.fshl.i64(i64 %2922, i64 %2922, i64 60)
  switch i64 %2923, label %2945 [
    i64 0, label %2924
    i64 1, label %2927
    i64 2, label %2931
    i64 3, label %2934
    i64 4, label %2938
    i64 5, label %2941
  ]

2924:                                             ; preds = %Handler_0x1d90.exit.i103
  %2925 = load i8, ptr %434, align 1
  %2926 = zext i8 %2925 to i32
  br label %Handler_0x1a90.exit.i

2927:                                             ; preds = %Handler_0x1d90.exit.i103
  %2928 = load i8, ptr %434, align 1
  %2929 = icmp eq i8 %2928, 0
  %2930 = zext i1 %2929 to i32
  br label %Handler_0x1a90.exit.i

2931:                                             ; preds = %Handler_0x1d90.exit.i103
  %2932 = load i8, ptr %433, align 1
  %2933 = zext i8 %2932 to i32
  br label %Handler_0x1a90.exit.i

2934:                                             ; preds = %Handler_0x1d90.exit.i103
  %2935 = load i8, ptr %433, align 1
  %2936 = icmp eq i8 %2935, 0
  %2937 = zext i1 %2936 to i32
  br label %Handler_0x1a90.exit.i

2938:                                             ; preds = %Handler_0x1d90.exit.i103
  %2939 = load i8, ptr %432, align 1
  %2940 = zext i8 %2939 to i32
  br label %Handler_0x1a90.exit.i

2941:                                             ; preds = %Handler_0x1d90.exit.i103
  %2942 = load i8, ptr %432, align 1
  %2943 = icmp eq i8 %2942, 0
  %2944 = zext i1 %2943 to i32
  br label %Handler_0x1a90.exit.i

2945:                                             ; preds = %Handler_0x1d90.exit.i103
  unreachable

Handler_0x1a90.exit.i:                            ; preds = %2941, %2938, %2934, %2931, %2927, %2924
  %2946 = phi i32 [ %2944, %2941 ], [ %2926, %2924 ], [ %2930, %2927 ], [ %2933, %2931 ], [ %2937, %2934 ], [ %2940, %2938 ]
  store i32 %2946, ptr %435, align 1
  %2947 = load i32, ptr %436, align 1
  %2948 = icmp eq i32 %2947, 0
  br i1 %2948, label %inst_0x1de81.i.i, label %Handler_0x1dc0.exit.i

inst_0x1de81.i.i:                                 ; preds = %Handler_0x1a90.exit.i
  %2949 = load i32, ptr %437, align 1
  %2950 = add i32 %2949, 6
  store i32 %2950, ptr %437, align 1
  br label %Handler_0x1dc0.exit.i

Handler_0x1dc0.exit.i:                            ; preds = %inst_0x1de81.i.i, %Handler_0x1a90.exit.i
  %2951 = load i16, ptr %2679, align 1
  %2952 = zext i16 %2951 to i32
  store i32 %2952, ptr %5, align 1
  store i32 226, ptr %6, align 1
  %2953 = zext i32 %2916 to i64
  switch i64 %2687, label %2989 [
    i64 0, label %2954
    i64 1, label %2956
    i64 2, label %2958
    i64 3, label %2960
    i64 4, label %2962
    i64 5, label %2964
    i64 6, label %2967
    i64 7, label %2978
  ]

2954:                                             ; preds = %Handler_0x1dc0.exit.i
  %2955 = add i32 %2916, %2682
  br label %Handler_0x1a30.exit1.i104

2956:                                             ; preds = %Handler_0x1dc0.exit.i
  %2957 = sub i32 %2916, %2682
  br label %Handler_0x1a30.exit1.i104

2958:                                             ; preds = %Handler_0x1dc0.exit.i
  %2959 = and i32 %2916, %2682
  br label %Handler_0x1a30.exit1.i104

2960:                                             ; preds = %Handler_0x1dc0.exit.i
  %2961 = or i32 %2916, %2682
  br label %Handler_0x1a30.exit1.i104

2962:                                             ; preds = %Handler_0x1dc0.exit.i
  %2963 = xor i32 %2916, %2682
  br label %Handler_0x1a30.exit1.i104

2964:                                             ; preds = %Handler_0x1dc0.exit.i
  %2965 = and i32 %2916, 65535
  %2966 = xor i32 %2965, 65535
  br label %Handler_0x1a30.exit1.i104

2967:                                             ; preds = %Handler_0x1dc0.exit.i
  %2968 = and i32 %2682, 15
  %2969 = trunc nuw nsw i32 %2968 to i8
  switch i8 %2969, label %2970 [
    i8 0, label %Handler_0x1a30.exit1.i104
    i8 1, label %2975
  ]

2970:                                             ; preds = %2967
  %2971 = add nsw i32 %2968, -1
  %2972 = zext nneg i32 %2971 to i64
  %2973 = shl nuw nsw i64 %2953, %2972
  %2974 = trunc i64 %2973 to i32
  br label %2975

2975:                                             ; preds = %2970, %2967
  %2976 = phi i32 [ %2974, %2970 ], [ %2916, %2967 ]
  %2977 = shl i32 %2976, 1
  br label %Handler_0x1a30.exit1.i104

2978:                                             ; preds = %Handler_0x1dc0.exit.i
  %2979 = and i32 %2682, 15
  %2980 = trunc nuw nsw i32 %2979 to i8
  switch i8 %2980, label %2983 [
    i8 0, label %Handler_0x1a30.exit1.i104
    i8 1, label %2981
  ]

2981:                                             ; preds = %2978
  %2982 = lshr i32 %2916, 1
  br label %Handler_0x1a30.exit1.i104

2983:                                             ; preds = %2978
  %2984 = add nsw i32 %2979, -1
  %2985 = zext nneg i32 %2984 to i64
  %2986 = lshr i64 %2953, %2985
  %2987 = lshr i64 %2986, 1
  %2988 = trunc nuw nsw i64 %2987 to i32
  br label %Handler_0x1a30.exit1.i104

2989:                                             ; preds = %Handler_0x1dc0.exit.i
  unreachable

Handler_0x1a30.exit1.i104:                        ; preds = %2983, %2981, %2978, %2975, %2967, %2964, %2962, %2960, %2958, %2956, %2954
  %2990 = phi i32 [ %2982, %2981 ], [ %2955, %2954 ], [ %2957, %2956 ], [ %2959, %2958 ], [ %2961, %2960 ], [ %2963, %2962 ], [ %2966, %2964 ], [ %2916, %2967 ], [ %2977, %2975 ], [ %2916, %2978 ], [ %2988, %2983 ]
  store i32 %2990, ptr %9, align 1
  store i32 %2726, ptr %53, align 1
  %2991 = icmp ult i32 %2727, %2728
  br i1 %2991, label %__block_stub_0.4.exit, label %inst_0x1dba.i2.i105

inst_0x1dba.i2.i105:                              ; preds = %Handler_0x1a30.exit1.i104
  tail call void @exit(i32 1) #5
  unreachable

__block_stub_0.4.exit:                            ; preds = %Handler_0x1a30.exit1.i104
  %2992 = load i64, ptr %61, align 1
  %2993 = load i32, ptr %63, align 1
  %2994 = trunc i32 %2993 to i16
  %2995 = getelementptr inbounds nuw i8, ptr %4, i64 %2992
  store i16 %2994, ptr %2995, align 1
  br label %block_0xc.i
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fshl.i64(i64, i64, i64) #1

; Function Attrs: nofree noreturn
declare void @exit(i32 noundef) #2

; Function Attrs: nofree nounwind
declare noundef i32 @fflush(ptr noundef captures(none)) #3

; Function Attrs: nofree nounwind
declare noundef i32 @getc(ptr noundef captures(none)) #3

; Function Attrs: nofree nounwind
declare noundef i32 @putc(i32 noundef, ptr noundef captures(none)) #3

; Function Attrs: nofree nounwind
declare noundef i64 @fwrite(ptr noundef readonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) #3

; Function Attrs: mustprogress nofree nosync nounwind willreturn memory(argmem: read)
declare noundef ptr @memchr(ptr noundef, i32 noundef, i64 noundef) #4

; Function Attrs: nofree nounwind
declare noalias noundef ptr @fopen(ptr noundef readonly captures(none), ptr noundef readonly captures(none)) #3

; Function Attrs: nofree nounwind
declare noundef i64 @fread(ptr noundef writeonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) #3

; Function Attrs: nofree nounwind
declare noundef i32 @fclose(ptr noundef captures(none)) #3

attributes #0 = { alwaysinline mustprogress sspstrong uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree nosync nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { cold nounwind }
