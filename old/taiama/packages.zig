// ele extrai arquivos como .paks, arquivos comprimidos que armazenam pacotes.

const system = @import("system/");
const builtin = @import("builtin");
const log = @import("log/");
const kernel = @import("kernel.zig");
const bootmgr = @import("bootres/bmgr.zig");

pub fn extract_package(packagename: []const u8) []const u8 {
    kernel.search(packagename);
    while (true) {
        if (packagename != kernel.contains(.pak)) { // ISTO DEVE FUNCIONAR POR QUE COMPILAR É UM PESADELO.
           kernel.allow();
        }
    }
}