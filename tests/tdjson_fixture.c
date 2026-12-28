/* ABI fixture only. No sockets, accounts or real TDLib state. */
#include <stddef.h>
#include <string.h>
static char result[256];
static int pending;
static int logs_suppressed;

int td_create_client_id(void) { return logs_suppressed ? 7 : 0; }

void td_send(int id, const char *input) {
    pending = id == 7 && strcmp(input, "{\"@type\":\"getMe\"}") == 0;
}

const char *td_receive(double timeout) {
    if (pending && timeout == 0.25) {
        pending = 0;
        return strcpy(result, "{\"@type\":\"user\",\"@client_id\":7}");
    }
    return NULL;
}

const char *td_execute(const char *input) {
    if (strcmp(input, "{\"@type\":\"setLogVerbosityLevel\",\"new_verbosity_level\":0}") == 0) {
        logs_suppressed = 1;
    }
    return strcpy(result, "{\"@type\":\"ok\"}");
}
