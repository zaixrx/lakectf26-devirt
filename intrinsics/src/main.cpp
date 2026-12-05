#include <cstring>
#include <cstdint>

struct Opcode 
{
    uint8_t bytes[6]; 
} __attribute__((packed));

struct Context 
{
    Opcode table[64];
} __attribute__((packed));;

extern "C" void __attribute__((always_inline)) __handler_stub(Context *__restrict__ context, uint8_t *__restrict__  memory);

extern "C" {
void __attribute__((always_inline)) __vm_stub(uint8_t * __restrict__ memory)
{
    Context context{};

    __handler_stub(reinterpret_cast<Context *__restrict__>(&context), memory);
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
