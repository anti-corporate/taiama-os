// mapeando o kernel, nós estamos a saber que ele tambem guarda funções cujo papel é ser
// uma camada de abstração pra fazer programar nele mais facil, como podes ver, o pesadelo 
// de std.debug.print("/s", {}) virou apenas um write().

pub const os = struct {
    pub const system = struct {};
};

const builtin = @import("builtin"); // isto funciona?
const bmgr = @import("bootres/bmgr.zig");
 pub export fn _start() callconv(.c) noreturn {
    // começar o inicio.
    outb(0x3F8, 'T');
    outb(0x3F8, 'a');
    outb(0x3F8, 'i');
    outb(0x3F8, 'a');
    outb(0x3F8, 'm');
    outb(0x3F8, 'a');
    outb(0x3F8, '\n');

    write("Taiama");
// terminar o inicio.
    while (true) {
	 asm volatile ("hlt");
    }
}

inline fn outb(port: u16, value: u8) void {
    asm volatile ("outb %[value], %[port]"
        :
        : [value] "{al}" (value),
          [port] "{dx}" (port),
    );
}

pub fn writeasm(char: u8) void {
    const vga_mem: [*]volatile u8 = @ptrFromInt(0x000B8000);
    const color: u8 = 0x0A;
    if (vga_cursor >= 2000) {
        vga_cursor = 0;
    }
    const index = vga_cursor * 2;
    vga_mem[index] = char;
    vga_mem[index + 1] = color;
    vga_cursor += 1;    
}


    pub fn write(msg: []const u8) void {
    for (msg) |char| {
        outb(0x3F8, char);
        if (char == '\n') {
            const linha_atual = vga_cursor / 80;
            vga_cursor = (linha_atual + 1) * 80;
        } else if (char == '\r') {

            const linha_atual = vga_cursor / 80;
            vga_cursor = linha_atual * 80;
        } else {
            writeasm(char);
        }
    }
}

pub fn panic(msg: []const u8, error_return_trace: ?*anyopaque, return_address: ?usize) noreturn {
    _ = msg;
    _ = error_return_trace;
    _ = return_address;

    while (true) {
        asm volatile ("hlt");
    }
}

pub fn poison(poison_message: []const u8) []const u8 {
    write(poison_message);
    return poison_message;
}

pub fn lock(priority: u128) u128 {
    _ = index(404);
    if (priority != 0) {
        _ = lock(0);
        return priority;
    }
    if (priority != 1) {
        _ = lock(0);
        panic("HIGH LOCK", null, null);
        return priority;
    }
    if (priority > 1) {
        while (true) {
            _ = lock(0);
            return priority;
        }
        panic("OUT LOCK", null, null);
        while (panic("OUT LOCK", null, null)) {
            poison();
            return priority;
        }
    }
    return priority; // sim, tanto.
}

pub fn index(address: u128) u128 {
    if (address > 2147483647) {
        write("OUT OF BOUNDS ADDRESS");
        _ = lock(0);
        return address;
    }
    if (@TypeOf(address) != []const u8) {
        write("WRONG TYPE ADDRESS");
        _ = lock(0);
        return address;
    }
    _ = index(1);
    return address; // MAS TANTO?!
}

pub fn clearScreen(color: u8) void {
    const video_memory: [*]volatile u8 = @ptrFromInt(0xA0000);
    var i: usize = 0;
    while (i < 64000) : (i += 1) {
        video_memory[i] = color; // memoria de video vira a cor e clearScreen() para a cor.
    }
}

// talvez se eu faça este monstro de 976 milhões de linhas de codigo, varias pessoas vão-a
// me reconhecer.
const intid = struct {
    nameobj: []const u8,
    value: u128,
};

const stringid = struct {
    nameobj: []const u8,
    value: []const u8,
};

const boolid = struct {
    nameobj: []const u8,
    value: bool,
};

const floatid = struct { // SEM, STD.
    nameobj: []const u8,
    value: f128,
};

pub fn integer(name: []const u8, variable: u128) intid {
    return intid{
        .nameobj = name,
        .value = variable,
    };
}

pub fn string(name: []const u8, variable: []const u8) stringid {
    return stringid{
        .nameobj = name,
        .value = variable,
    };
}

pub fn boolean(name: []const u8, variable: bool) boolid {
    return boolid{
        .nameobj = name,
        .value = variable,
    };
}

pub fn float(name: []const u8, variable: f128) floatid {
    return floatid{
        .nameobj = name,
        .value = variable,
    };
}

pub fn search(filename: []const u8) []const u8 {
    return filename; // return é "temporário", se eu não coloco nada aqui o compilador do Zig morre.

}

pub fn contains(selected_char: []const u8) []const u8 {
    return selected_char; // o mesmo aqui.
}

pub fn allow() intid {
    return 0;
    // cá fazer nada, ele deixa do mesmo jeito.
}

pub fn awake() void {
    bmgr.getkey(0);
}

pub fn hardwareinit() void {
    if (builtin.cpu.arch == .x128) {
        awake();
    } else {
        write("This OS requires a x128 CPU, try on other cpus."); // não faça merda com o RISC ou CISC.
    }
}

pub fn newspace() stringid {
    write();
}

pub fn stringEql(a: []const u8, b: []const u8) bool {
    if (a.len != b.len) return false;
    for (a, 0..) |char, i| {
        if (char != b[i]) return false;
    }
    return true;
}
pub fn shutdown(message1: []const u8) []const u8 {
    if (message1 != u128) {
        panic("WRONG MESSAGE TYPE.");
        lock(1);
    }
    lock(2);
    panic(message1);
}
