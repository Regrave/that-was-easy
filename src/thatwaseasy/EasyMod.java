package thatwaseasy;

import net.minecraft.network.chat.Component;
import net.neoforged.fml.common.Mod;
import net.neoforged.neoforge.common.NeoForge;
import net.neoforged.neoforge.event.entity.player.PlayerEvent;

@Mod("thatwaseasy")
public final class EasyMod {
    public EasyMod() {
        NeoForge.EVENT_BUS.addListener(PlayerEvent.PlayerLoggedInEvent.class, e ->
            e.getEntity().getServer().getPlayerList().broadcastSystemMessage(Component.literal("that was easy!"), false));
    }
}
