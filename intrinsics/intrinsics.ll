; ModuleID = 'src/main.cpp'
source_filename = "src/main.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@__undef = external local_unnamed_addr global i64, align 8
@_ZL16__putc_signature = internal constant ptr @putc, align 8
@_ZL16__getc_signature = internal constant ptr @getc, align 8
@_ZL18__fclose_signature = internal constant ptr @fclose, align 8
@_ZL18__fflush_signature = internal constant ptr @fflush, align 8
@_ZL17__fopen_signature = internal constant ptr @fopen, align 8
@_ZL17__fread_signature = internal constant ptr @fread, align 8
@_ZL18__fwrite_signature = internal constant ptr @fwrite, align 8
@_ZL18__memchr_signature = internal constant ptr @memchr, align 8
@_ZL16__exit_signature = internal constant ptr @exit, align 8
@llvm.compiler.used = appending global [18 x ptr] [ptr @_ZL16__exit_signature, ptr @_ZL16__getc_signature, ptr @_ZL16__putc_signature, ptr @_ZL17__fopen_signature, ptr @_ZL17__fread_signature, ptr @_ZL18__fclose_signature, ptr @_ZL18__fflush_signature, ptr @_ZL18__fwrite_signature, ptr @_ZL18__memchr_signature, ptr @__exit_signature, ptr @__fclose_signature, ptr @__fflush_signature, ptr @__fopen_signature, ptr @__fread_signature, ptr @__fwrite_signature, ptr @__getc_signature, ptr @__memchr_signature, ptr @__putc_signature], section "llvm.metadata"

@__putc_signature = internal alias ptr, ptr @_ZL16__putc_signature
@__getc_signature = internal alias ptr, ptr @_ZL16__getc_signature
@__fclose_signature = internal alias ptr, ptr @_ZL18__fclose_signature
@__fflush_signature = internal alias ptr, ptr @_ZL18__fflush_signature
@__fopen_signature = internal alias ptr, ptr @_ZL17__fopen_signature
@__fread_signature = internal alias ptr, ptr @_ZL17__fread_signature
@__fwrite_signature = internal alias ptr, ptr @_ZL18__fwrite_signature
@__memchr_signature = internal alias ptr, ptr @_ZL18__memchr_signature
@__exit_signature = internal alias ptr, ptr @_ZL16__exit_signature

; Function Attrs: mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable
define dso_local void @_Z17__retain_pointersv() local_unnamed_addr #0 {
entry:
  store i64 0, ptr @__undef, align 8, !tbaa !9
  ret void
}

; Function Attrs: nofree nounwind
declare noundef i32 @putc(i32 noundef, ptr noundef captures(none)) #1

; Function Attrs: nofree nounwind
declare noundef i32 @getc(ptr noundef captures(none)) #1

; Function Attrs: nofree nounwind
declare noundef i32 @fclose(ptr noundef captures(none)) #1

; Function Attrs: nofree nounwind
declare noundef i32 @fflush(ptr noundef captures(none)) #1

; Function Attrs: nofree nounwind
declare noalias noundef ptr @fopen(ptr noundef readonly captures(none), ptr noundef readonly captures(none)) #1

; Function Attrs: nofree nounwind
declare noundef i64 @fread(ptr noundef writeonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) #1

; Function Attrs: nofree nounwind
declare noundef i64 @fwrite(ptr noundef readonly captures(none), i64 noundef, i64 noundef, ptr noundef captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read)
declare noundef ptr @memchr(ptr noundef, i32 noundef, i64 noundef) #2

; Function Attrs: nofree noreturn
declare void @exit(i32 noundef) #3

; Function Attrs: alwaysinline mustprogress sspstrong uwtable
define dso_local void @__block_stub_0(ptr noalias noundef %memory) local_unnamed_addr #4 {
entry:
  tail call void @__handler_stub(i8 noundef zeroext 0, i8 noundef zeroext 1, i8 noundef zeroext 2, i16 noundef zeroext 3, ptr noundef %memory)
  ret void
}

declare void @__handler_stub(i8 noundef zeroext, i8 noundef zeroext, i8 noundef zeroext, i16 noundef zeroext, ptr noundef) local_unnamed_addr #5

; Function Attrs: alwaysinline mustprogress sspstrong uwtable
define dso_local void @__vm_stub(ptr noalias noundef %memory) local_unnamed_addr #4 {
entry:
  tail call void @__block_stub_1(ptr noundef %memory)
  ret void
}

declare void @__block_stub_1(ptr noundef) local_unnamed_addr #5

; Function Attrs: mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(argmem: read) uwtable
define dso_local zeroext i8 @__remill_read_memory_8(ptr noalias nofree noundef readonly captures(none) %memory, i64 noundef %addr) local_unnamed_addr #6 {
entry:
  %arrayidx = getelementptr inbounds nuw i8, ptr %memory, i64 %addr
  %v.0.copyload = load i8, ptr %arrayidx, align 1
  ret i8 %v.0.copyload
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(argmem: read) uwtable
define dso_local zeroext i16 @__remill_read_memory_16(ptr noalias nofree noundef readonly captures(none) %memory, i64 noundef %addr) local_unnamed_addr #6 {
entry:
  %arrayidx = getelementptr inbounds nuw i8, ptr %memory, i64 %addr
  %v.0.copyload = load i16, ptr %arrayidx, align 1
  ret i16 %v.0.copyload
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(argmem: read) uwtable
define dso_local i32 @__remill_read_memory_32(ptr noalias nofree noundef readonly captures(none) %memory, i64 noundef %addr) local_unnamed_addr #6 {
entry:
  %arrayidx = getelementptr inbounds nuw i8, ptr %memory, i64 %addr
  %v.0.copyload = load i32, ptr %arrayidx, align 1
  ret i32 %v.0.copyload
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(argmem: read) uwtable
define dso_local i64 @__remill_read_memory_64(ptr noalias nofree noundef readonly captures(none) %memory, i64 noundef %addr) local_unnamed_addr #6 {
entry:
  %arrayidx = getelementptr inbounds nuw i8, ptr %memory, i64 %addr
  %v.0.copyload = load i64, ptr %arrayidx, align 1
  ret i64 %v.0.copyload
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(argmem: write) uwtable
define dso_local noundef ptr @__remill_write_memory_8(ptr noalias nofree noundef returned writeonly captures(ret: address, provenance) %memory, i64 noundef %addr, i8 noundef zeroext %value) local_unnamed_addr #7 {
entry:
  %arrayidx = getelementptr inbounds nuw i8, ptr %memory, i64 %addr
  store i8 %value, ptr %arrayidx, align 1
  ret ptr %memory
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(argmem: write) uwtable
define dso_local noundef ptr @__remill_write_memory_16(ptr noalias nofree noundef returned writeonly captures(ret: address, provenance) %memory, i64 noundef %addr, i16 noundef zeroext %value) local_unnamed_addr #7 {
entry:
  %arrayidx = getelementptr inbounds nuw i8, ptr %memory, i64 %addr
  store i16 %value, ptr %arrayidx, align 1
  ret ptr %memory
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(argmem: write) uwtable
define dso_local noundef ptr @__remill_write_memory_32(ptr noalias nofree noundef returned writeonly captures(ret: address, provenance) %memory, i64 noundef %addr, i32 noundef %value) local_unnamed_addr #7 {
entry:
  %arrayidx = getelementptr inbounds nuw i8, ptr %memory, i64 %addr
  store i32 %value, ptr %arrayidx, align 1
  ret ptr %memory
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(argmem: write) uwtable
define dso_local noundef ptr @__remill_write_memory_64(ptr noalias nofree noundef returned writeonly captures(ret: address, provenance) %memory, i64 noundef %addr, i64 noundef %value) local_unnamed_addr #7 {
entry:
  %arrayidx = getelementptr inbounds nuw i8, ptr %memory, i64 %addr
  store i64 %value, ptr %arrayidx, align 1
  ret ptr %memory
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef ptr @__remill_barrier_load_load(ptr noalias nofree noundef readnone returned captures(ret: address, provenance) %memory) local_unnamed_addr #8 {
entry:
  ret ptr %memory
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef ptr @__remill_barrier_load_store(ptr noalias nofree noundef readnone returned captures(ret: address, provenance) %memory) local_unnamed_addr #8 {
entry:
  ret ptr %memory
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef ptr @__remill_barrier_store_load(ptr noalias nofree noundef readnone returned captures(ret: address, provenance) %memory) local_unnamed_addr #8 {
entry:
  ret ptr %memory
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef ptr @__remill_barrier_store_store(ptr noalias nofree noundef readnone returned captures(ret: address, provenance) %memory) local_unnamed_addr #8 {
entry:
  ret ptr %memory
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef ptr @__remill_atomic_begin(ptr noalias nofree noundef readnone returned captures(ret: address, provenance) %memory) local_unnamed_addr #8 {
entry:
  ret ptr %memory
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef ptr @__remill_atomic_end(ptr noalias nofree noundef readnone returned captures(ret: address, provenance) %memory) local_unnamed_addr #8 {
entry:
  ret ptr %memory
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef ptr @__remill_delay_slot_begin(ptr noalias nofree noundef readnone returned captures(ret: address, provenance) %memory) local_unnamed_addr #8 {
entry:
  ret ptr %memory
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef ptr @__remill_delay_slot_end(ptr noalias nofree noundef readnone returned captures(ret: address, provenance) %memory) local_unnamed_addr #8 {
entry:
  ret ptr %memory
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef ptr @__remill_missing_block(ptr noalias nofree noundef readnone captures(none) %0, i64 noundef %1, ptr noalias nofree noundef readnone returned captures(ret: address, provenance) %memory) local_unnamed_addr #8 {
entry:
  ret ptr %memory
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef ptr @__remill_function_return(ptr noalias nofree noundef readnone captures(none) %0, i64 noundef %1, ptr noalias nofree noundef readnone returned captures(ret: address, provenance) %memory) local_unnamed_addr #8 {
entry:
  ret ptr %memory
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef ptr @__remill_jump(ptr noalias nofree noundef readnone captures(none) %0, i64 noundef %1, ptr noalias nofree noundef readnone returned captures(ret: address, provenance) %memory) local_unnamed_addr #8 {
entry:
  ret ptr %memory
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef zeroext i8 @__remill_undefined_8() local_unnamed_addr #8 {
entry:
  ret i8 0
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef zeroext i16 @__remill_undefined_16() local_unnamed_addr #8 {
entry:
  ret i16 0
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef i32 @__remill_undefined_32() local_unnamed_addr #8 {
entry:
  ret i32 0
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef i64 @__remill_undefined_64() local_unnamed_addr #8 {
entry:
  ret i64 0
}

; Function Attrs: alwaysinline mustprogress norecurse nounwind sspstrong willreturn uwtable
define dso_local noundef ptr @__remill_compare_exchange_memory_32(ptr noalias nofree noundef returned captures(ret: address, provenance) %memory, i64 noundef %addr, ptr nofree noundef nonnull align 4 captures(none) dereferenceable(4) %expected, i32 noundef %desired) local_unnamed_addr #9 {
entry:
  %arrayidx = getelementptr inbounds nuw i8, ptr %memory, i64 %addr
  %0 = load i32, ptr %expected, align 4, !tbaa !11
  %conv = trunc i32 %0 to i8
  %conv1 = trunc i32 %desired to i8
  %1 = cmpxchg ptr %arrayidx, i8 %conv, i8 %conv1 seq_cst seq_cst, align 1
  %2 = extractvalue { i8, i1 } %1, 0
  %conv2 = zext i8 %2 to i32
  store i32 %conv2, ptr %expected, align 4, !tbaa !11
  ret ptr %memory
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @__remill_flag_computation_zero(i1 noundef returned zeroext %result, ...) local_unnamed_addr #8 {
entry:
  ret i1 %result
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @__remill_flag_computation_sign(i1 noundef returned zeroext %result, ...) local_unnamed_addr #8 {
entry:
  ret i1 %result
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @__remill_flag_computation_overflow(i1 noundef returned zeroext %result, ...) local_unnamed_addr #8 {
entry:
  ret i1 %result
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @__remill_flag_computation_carry(i1 noundef returned zeroext %result, ...) local_unnamed_addr #8 {
entry:
  ret i1 %result
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @__remill_compare_sle(i1 noundef returned zeroext %result) local_unnamed_addr #8 {
entry:
  ret i1 %result
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @__remill_compare_slt(i1 noundef returned zeroext %result) local_unnamed_addr #8 {
entry:
  ret i1 %result
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @__remill_compare_sge(i1 noundef returned zeroext %result) local_unnamed_addr #8 {
entry:
  ret i1 %result
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @__remill_compare_sgt(i1 noundef returned zeroext %result) local_unnamed_addr #8 {
entry:
  ret i1 %result
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @__remill_compare_ule(i1 noundef returned zeroext %result) local_unnamed_addr #8 {
entry:
  ret i1 %result
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @__remill_compare_ult(i1 noundef returned zeroext %result) local_unnamed_addr #8 {
entry:
  ret i1 %result
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @__remill_compare_ugt(i1 noundef returned zeroext %result) local_unnamed_addr #8 {
entry:
  ret i1 %result
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @__remill_compare_uge(i1 noundef returned zeroext %result) local_unnamed_addr #8 {
entry:
  ret i1 %result
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @__remill_compare_eq(i1 noundef returned zeroext %result) local_unnamed_addr #8 {
entry:
  ret i1 %result
}

; Function Attrs: alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable
define dso_local noundef zeroext i1 @__remill_compare_neq(i1 noundef returned zeroext %result) local_unnamed_addr #8 {
entry:
  ret i1 %result
}

attributes #0 = { mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(write, argmem: none, inaccessiblemem: none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nofree nounwind "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: read) "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nofree noreturn "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { alwaysinline mustprogress sspstrong uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { alwaysinline mustprogress nofree norecurse nosync nounwind sspstrong willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { alwaysinline mustprogress norecurse nounwind sspstrong willreturn uwtable "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2}
!llvm.ident = !{!3}
!llvm.errno.tbaa = !{!4}

!0 = !{i32 8, !"PIC Level", i32 2}
!1 = !{i32 7, !"PIE Level", i32 2}
!2 = !{i32 7, !"uwtable", i32 2}
!3 = !{!"clang version 23.1.1"}
!4 = !{!5, !6, i64 0}
!5 = !{!"__libc_errno", !6, i64 0}
!6 = !{!"int", !7, i64 0}
!7 = !{!"omnipotent char", !8, i64 0}
!8 = !{!"Simple C++ TBAA"}
!9 = !{!10, !10, i64 0}
!10 = !{!"long", !7, i64 0}
!11 = !{!6, !6, i64 0}
