#include "../otpch.h"

#include "../outputmessage.h"
#include "../protocol.h"

#include "test_support.h"

namespace {

class EncryptedTestProtocol final : public Protocol
{
public:
    EncryptedTestProtocol() : Protocol(Connection_ptr{}) { enableXTEAEncryption(); }

    void onRecvFirstMessage(NetworkMessage&) override {}
};

} // namespace

TEST_CASE(encrypted_near_limit_packet_keeps_xtea_framing)
{
    for (size_t bodySize : {size_t{65472}, size_t{65477}}) {
        std::vector<uint8_t> body(bodySize, 0x42);
        auto msg = std::make_shared<OutputMessage>();
        msg->append(std::span<const uint8_t>(body));

        EncryptedTestProtocol protocol;
        protocol.onSendMessage(msg);

        CHECK(msg->getLength() == 65486);
        CHECK((msg->getLength() - 6) % 8 == 0);
        uint16_t outerLength = 0;
        std::memcpy(&outerLength, msg->getOutputBuffer(), sizeof(outerLength));
        CHECK(outerLength == msg->getLength() - sizeof(outerLength));
    }
}

TFS_TEST_MAIN()
