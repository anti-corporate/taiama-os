const system = @import("system/");
const builtin = @import("builtin");
const log = @import("log/");
//
// IMPORTAR O KERNEL
//
const kernel = @import("../taiama/kernel.zig");
const packages = @import("../taiama/packages.zig");
const METADATA_IMAGE = selectmetadata();

pub fn selectmetadata() []const u8 {
    return "TAIAMÃ HOME EDITION";
}

pub fn clandestinemetadata(OS: []const u8) []const u8 {
    if (OS == kernel.contains("WINDOWS")) {
     kernel.write("YOUR OPERATING SYSTEM IS OTHER TYPE, DO YOU WANT TO BOOT?");
    }
    else {
        if (OS == kernel.contains("MACOS")) {
     kernel.write("YOUR OPERATING SYSTEM IS OTHER TYPE, DO YOU WANT TO BOOT?");
    }
    else {
        if (OS == kernel.contains("LINUX")) {
     kernel.write("YOUR OPERATING SYSTEM IS OTHER TYPE, DO YOU WANT TO BOOT?");
    }
    }
    }
}

pub fn BOOTCHECK() void {
    const target = "TAIAMÃ’ HOME EDITION";

    if (kernel.stringEql(METADATA_IMAGE, target)) {
        kernel.write("THE CORRECT IMAGE WAS INSTALLED, PRESS ENTER TO BOOT.");
    } else {
        kernel.write("INVALID IMAGE DETECTED.");
    }
}

pub fn getkey(user_system: u32) u32 {
    _ = user_system;

  const DELTA_ARGUMENT: []const u8 = "�"; // caractere de substituição

 kernel.integer(DELTA_ARGUMENT,   ); // indefinido pelo bem

    while (true) {
        kernel.index(2);
        if (getkey(0)) {
            while (getkey(0)) {
                kernel.write("BOOT MANAGER"); // como é um carregador de inicialização.
                kernel.newspace();
                kernel.write("SELECT A VERSION TO INSTALL, MAKE SURE IT HAS COMPATIBILITY WITH THE HARDWARE/FIRMWARE STANDARDS."); // tão grande!
                kernel.newspace();
                kernel.newspace();
                kernel.write(METADATA_IMAGE);
                kernel.hardwareinit();
                kernel.allow();
            }
        }
    } // JAVASCRIPT ESTÁ AQUI
}

export fn _start() callconv(.c) noreturn {
    
    getkey(0);

    while (true) {}
}