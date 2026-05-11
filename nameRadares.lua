-- device_mapper_udp.lua
-- Mapeia portas UDP para nomes de equipamentos
-- Edite os nomes conforme necessário

local device_proto = Proto("device_mapper", "Device Mapper (UDP)")

local f_device = ProtoField.string("device.name", "Device Name")

device_proto.fields = { f_device }

local udp_dst = Field.new("udp.dstport")

-- =========================================
-- MAPEAMENTO DE PORTAS
-- =========================================

local port_to_name = {

    [50141] = "RSP",
    [50241] = "RSP",
    [50121] = "RGR",
    [50221] = "RGR",
    [50132] = "RSC",
    [50232] = "RSC",
    [50111] = "RSR",
    [50211] = "RSR",
    [50142] = "RMO",
    [50242] = "RMO",
    [50112] = "RKP",
    [50212] = "RKP",
    [50113] = "RSJ",
    [50213] = "RSJ",
    [50122] = "RPC",
    [50222] = "RPC",
    [50131] = "RYS",
    [50231] = "RYS",
}

-- =========================================
-- DISSECTOR
-- =========================================

function device_proto.dissector(buffer, pinfo, tree)

    local subtree = tree:add(device_proto, buffer(), "Device Mapping (UDP)")

    local port = nil

    local udp_port = udp_dst()

    if udp_port then
        port = tonumber(tostring(udp_port))
    end

    local device = "DESCONHECIDO"

    if port and port_to_name[port] then
        device = port_to_name[port]
    end

    subtree:add(f_device, device)

end

register_postdissector(device_proto)