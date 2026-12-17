#include <cstring>
#include <cstdint>

struct Opcode 
{
    uint8_t b0;
    uint8_t b1;
    uint8_t b2;
    uint8_t b3;
    uint16_t w4;
} __attribute__((packed));

struct Context 
{
    Opcode table[64];
} __attribute__((packed));;

extern "C" uint64_t __undef;

void __retain_pointers()
{
    __undef = 0;
}

extern "C" {
int putc(int, void *);
int getc(void *);
int fclose(void *);
int fflush(void *);
void *fopen(const char *, const char *);
unsigned long fread(void *, unsigned long, unsigned long, void *);
unsigned long fwrite(const void *, unsigned long, unsigned long, void *);
[[noreturn]] void exit(int);

[[gnu::used]] static int (*const __putc_signature)(int, void *) = &putc;
[[gnu::used]] static int (*const __getc_signature)(void *) = &getc;
[[gnu::used]] static int (*const __fclose_signature)(void *) = &fclose;
[[gnu::used]] static int (*const __fflush_signature)(void *) = &fflush;
[[gnu::used]] static void *(*const __fopen_signature)(const char *, const char *) = &fopen;
[[gnu::used]] static unsigned long (*const __fread_signature)(void *, unsigned long, unsigned long, void *) = &fread;
[[gnu::used]] static unsigned long (*const __fwrite_signature)(const void *, unsigned long, unsigned long, void *) = &fwrite;
[[gnu::used]] static const void *(*const __memchr_signature)(const void *, int, unsigned long) = &std::memchr;
[[gnu::used]] static void (*const __exit_signature)(int) = &exit;

void __attribute__((always_inline)) __handler_stub(uint8_t a1, uint8_t a2, uint8_t a3, uint16_t w4, uint8_t *__restrict__  memory);

void __attribute__((always_inline)) __block_stub_0(uint8_t * __restrict__ memory)
{
    // throw away constants
    __handler_stub(0, 1, 2, 3, memory);
}

void __attribute__((always_inline)) __block_stub_1(uint8_t * __restrict__ memory); // used to avoid early inline

void __attribute__((always_inline)) __vm_stub(uint8_t * __restrict__ memory)
{
    __block_stub_1(memory);
}

uint8_t __remill_read_memory_8(uint8_t * __restrict__ memory, uint64_t addr)
{
    uint8_t v{};
    std::memcpy(&v, &memory[addr], sizeof(v));
    return v;
}

uint16_t __remill_read_memory_16(uint8_t * __restrict__ memory, uint64_t addr)
{
    uint16_t v{};
    std::memcpy(&v, &memory[addr], sizeof(v));
    return v;
}

uint32_t __remill_read_memory_32(uint8_t * __restrict__ memory, uint64_t addr)
{
    uint32_t v{};
    std::memcpy(&v, &memory[addr], sizeof(v));
    return v;
}

uint64_t __remill_read_memory_64(uint8_t * __restrict__ memory, uint64_t addr)
{
    uint64_t v{};
    std::memcpy(&v, &memory[addr], sizeof(v));
    return v;
}

// uint8_t * __restrict__ __remill_read_memory_f80(uint8_t * __restrict__ memory, uint64_t addr, native_float80_t& value)
// {
//     std::memcpy(&value, &__ram[addr], sizeof(value));
//     return memory;
// }

uint8_t * __remill_write_memory_8(uint8_t * __restrict__ memory, uint64_t addr, uint8_t value)
{
    std::memcpy(&memory[addr], &value, sizeof(value));
    return memory;
}

uint8_t * __remill_write_memory_16(uint8_t * __restrict__ memory, uint64_t addr, uint16_t value)
{
    std::memcpy(&memory[addr], &value, sizeof(value));
    return memory;
}

uint8_t * __remill_write_memory_32(uint8_t * __restrict__ memory, uint64_t addr, uint32_t value)
{
    std::memcpy(&memory[addr], &value, sizeof(value));
    return memory;
}

uint8_t * __remill_write_memory_64(uint8_t * __restrict__ memory, uint64_t addr, uint64_t value)
{
    std::memcpy(&memory[addr], &value, sizeof(value));
    return memory;
}

uint8_t * __attribute__((always_inline)) __remill_barrier_load_load(uint8_t * __restrict__ memory)
{
    return memory;
}

uint8_t * __attribute__((always_inline)) __remill_barrier_load_store(uint8_t * __restrict__ memory)
{
    return memory;
}

uint8_t * __attribute__((always_inline)) __remill_barrier_store_load(uint8_t * __restrict__ memory)
{
    return memory;
}

uint8_t * __attribute__((always_inline)) __remill_barrier_store_store(uint8_t * __restrict__ memory)
{
    return memory;
}

uint8_t * __attribute__((always_inline)) __remill_atomic_begin(uint8_t * __restrict__ memory)
{
    return memory;
}

uint8_t * __attribute__((always_inline)) __remill_atomic_end(uint8_t * __restrict__ memory)
{
    return memory;
}

uint8_t * __attribute__((always_inline)) __remill_delay_slot_begin(uint8_t * __restrict__ memory)
{
    return memory;
}

uint8_t * __attribute__((always_inline)) __remill_delay_slot_end(uint8_t * __restrict__ memory)
{
    return memory;
}

uint8_t * __attribute__((always_inline)) __remill_missing_block(uint8_t * __restrict__, uint64_t, uint8_t * __restrict__ memory)
{
    return memory;
}

uint8_t * __attribute__((always_inline)) __remill_function_return(uint8_t * __restrict__, uint64_t, uint8_t * __restrict__ memory)
{
    return memory;
}

uint8_t * __attribute__((always_inline)) __remill_jump(uint8_t * __restrict__, uint64_t, uint8_t * __restrict__ memory)
{
    return memory;
}

uint8_t __attribute__((always_inline)) __remill_undefined_8(void)
{
    return 0;
}

uint16_t __attribute__((always_inline)) __remill_undefined_16(void)
{
    return 0;
}

uint32_t __attribute__((always_inline)) __remill_undefined_32(void)
{
    return 0;
}

uint64_t __attribute__((always_inline)) __remill_undefined_64(void)
{
    return 0;
}

uint8_t * __attribute__((always_inline)) __remill_compare_exchange_memory_32(uint8_t * __restrict__ memory, uint64_t addr, uint32_t& expected, uint32_t desired)
{
    expected = __sync_val_compare_and_swap(&memory[addr], expected, desired);
    return memory;
}

// float32_t __attribute__((always_inline)) __remill_undefined_f32(void)
// {
//     return 0.0;
// }

// float64_t __attribute__((always_inline)) __remill_undefined_f64(void)
// {
//     return 0.0;
// }

// float80_t __attribute__((always_inline)) __remill_undefined_f80(void)
// {
//     return {0};
// }

bool __attribute__((always_inline)) __remill_flag_computation_zero(bool result, ...)
{
    return result;
}

bool __attribute__((always_inline)) __remill_flag_computation_sign(bool result, ...)
{
    return result;
}

bool __attribute__((always_inline)) __remill_flag_computation_overflow(bool result, ...)
{
    return result;
}

bool __attribute__((always_inline)) __remill_flag_computation_carry(bool result, ...)
{
    return result;
}

bool __attribute__((always_inline)) __remill_compare_sle(bool result)
{
    return result;
}

bool __attribute__((always_inline)) __remill_compare_slt(bool result)
{
    return result;
}

bool __attribute__((always_inline)) __remill_compare_sge(bool result)
{
    return result;
}

bool __attribute__((always_inline)) __remill_compare_sgt(bool result)
{
    return result;
}

bool __attribute__((always_inline)) __remill_compare_ule(bool result)
{
    return result;
}

bool __attribute__((always_inline)) __remill_compare_ult(bool result)
{
    return result;
}

bool __attribute__((always_inline)) __remill_compare_ugt(bool result)
{
    return result;
}

bool __attribute__((always_inline)) __remill_compare_uge(bool result)
{
    return result;
}

bool __attribute__((always_inline)) __remill_compare_eq(bool result)
{
    return result;
}

bool __attribute__((always_inline)) __remill_compare_neq(bool result)
{
    return result;
}
}
