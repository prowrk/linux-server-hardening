#!/usr/bin/env bats

setup() {
    TEST_DIR="$(mktemp -d)"
    PROJECT_DIR="$TEST_DIR/project"
    MOCK_BIN="$TEST_DIR/mock-bin"

    mkdir -p "$PROJECT_DIR/scripts" "$MOCK_BIN"

    cp "$BATS_TEST_DIRNAME/../scripts/system-audit.sh" \
       "$PROJECT_DIR/scripts/system-audit.sh"

    # Provide a predictable timestamp for report naming.
    cat > "$MOCK_BIN/date" <<'MOCK'
#!/bin/sh
if [ "$1" = "+%Y%m%d_%H%M%S" ]; then
    echo "20261203_120000"
else
    echo "Mock test date"
fi
MOCK

    chmod +x "$MOCK_BIN/date"

    # Mock system commands so tests never inspect real services.
    for command_name in hostnamectl uname uptime lscpu free df systemctl ss ufw nft iptables; do
        cat > "$MOCK_BIN/$command_name" <<'MOCK'
#!/bin/sh
echo "Mock command executed: $0 $*"
MOCK
        chmod +x "$MOCK_BIN/$command_name"
    done

    export PATH="$MOCK_BIN:$PATH"
}

teardown() {
    rm -rf "$TEST_DIR"
}

@test "audit script has valid Bash syntax" {
    run bash -n "$PROJECT_DIR/scripts/system-audit.sh"
    [ "$status" -eq 0 ]
}

@test "audit creates a report" {
    run bash "$PROJECT_DIR/scripts/system-audit.sh"

    [ "$status" -eq 0 ]
    [ -f "$PROJECT_DIR/reports/system_audit_20261203_120000.txt" ]
}

@test "audit report has restricted permissions" {
    run bash "$PROJECT_DIR/scripts/system-audit.sh"

    [ "$status" -eq 0 ]

    permissions="$(stat -c '%a' \
        "$PROJECT_DIR/reports/system_audit_20261203_120000.txt")"

    [ "$permissions" = "600" ]
}

@test "audit refuses to overwrite an existing report" {
    mkdir -p "$PROJECT_DIR/reports"

    touch "$PROJECT_DIR/reports/system_audit_20261203_120000.txt"

    run bash "$PROJECT_DIR/scripts/system-audit.sh"

    [ "$status" -eq 1 ]
    [[ "$output" == *"Refusing to overwrite"* ]]
}

@test "audit continues when a system command fails" {
    cat > "$MOCK_BIN/hostnamectl" <<'MOCK'
#!/bin/sh
echo "Simulated command failure" >&2
exit 1
MOCK
    chmod +x "$MOCK_BIN/hostnamectl"

    run bash "$PROJECT_DIR/scripts/system-audit.sh"

    [ "$status" -eq 0 ]

    report="$PROJECT_DIR/reports/system_audit_20261203_120000.txt"

    [ -f "$report" ]
    grep -Fq "[Information unavailable or command returned an error.]" "$report"
    grep -Fq "AUDIT COMPLETE" "$report"
}
