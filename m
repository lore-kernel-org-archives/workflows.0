Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176545;
	b=Hi4jmN7sBNc0q+Qkwys09OlVEB9NW+YGzT8zoN5Gp1LfrAC6XXwkCKlkkfMNCQJuX1gN
	 2W6KR5xmJSnDPolj5h/RChiSbRBPnMkqewhaOlxdUI1ocr/iUdcYsA6eFFUYEIV9AEGOW
	 YmUvpnfynE6SlBlcOEUvS5cFfCx72bbCZylqaU1k5KeQoTfH0Z2WpCDSsFKTsJgQbzORb
	 6ukIs0ZG0k8Y9Cyy00zttelzizmo8NRPSuH4NVzIwEaW9RB4wnKg6k9eJOURzYxbqc5Q7
	 QqoEERH9uubeNqgFKF7yo2xWTZo9syINkP7OkB4vREa0uGUbhZ24XWwrsjQG03HF8rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZAGpqxddWUZPpzSrfvYVZ5VKz1y267SJ864sHDg8zRY=;
	b=YBLWn2+qOKy8kZ4wvmH9cwmQkSHWtAOER7FqFEIuCmt+fAeyefslbuSimSwVoLLBTsRB
	 a2Ucdf0VahLbZ4cHa6dPTXVlsKM4lCjRegQEgBalnwu0R4dUAoDcNQ+tBz5x7+KusrlvD
	 sS1sv7WH3hEG895LTZlXoH0JNmbsv46hF6DffPaLoxcVu5HJp4TKE6wGCRc8NtSuJpIwu
	 PGr/YIRG7456aPpHJ35/WWDCEfHxG5xBhprTz9Hs2ksYkbA0WN+grYHqEeMInRSnaM4w6
	 AjYs61V2SZ3+yIoDXPeCENGNO9Nkl38D6tYgeP23NyYO/z9UOXAub68bsG09t/CuA6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyH+izMY;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54AD606A31D
	for <workflows@vger.kernel.org>; Sun, 13 Dec 2026 15:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B54AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyH+izMY
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b5aabaaf5cso820857a91.1
        for <workflows@vger.kernel.org>; Sun, 13 Dec 2026 07:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176544; x=1797781344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZAGpqxddWUZPpzSrfvYVZ5VKz1y267SJ864sHDg8zRY=;
        b=QyH+izMYDSF0DHDSlv5g4uJukGVrqc3sdBfyixvakaxmhHej2JwFFkgInv9iH0KDou
         SpjvtFgqFrzwsU96M6HTJy3msoK8f9gpOABl2+dCan2MqZsw9aMJZLacOdukd9AF8UTk
         c1T2ZZeMsFhwPI/blAyVHj96pEBEfl8moj6kght5y0wCpzFuRq7YJTj3ZmMRGIL5Jei4
         35yWLGNOavV0yohngT+m3watzdNth/FZ8hZ8G4y8PMfXh9XUBdHi9S5Y/cSjAtGvL0M7
         daOadywDV4T4QkcsmZmHX0poqlmmhe9tTl/3uNvLl+HQsAicYAcJmTwTPLgSAxTQwjy/
         yIjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176544; x=1797781344;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZAGpqxddWUZPpzSrfvYVZ5VKz1y267SJ864sHDg8zRY=;
        b=iHDTG2hXDQ6U+wp+7S54O8hkv4ny5Xf1EFulECp/hT5tItmfcotRTDOrgpuzBtuXMb
         9BMl3O3ZcCPpRQ2uniT1c1jhm2mEUAG17eHXd7YDWIEy4gEUGPRobmNfAZ5Z+1w6OW3X
         JUgVI43Ty8Jysw/vUefBoxv6VUwKvMalHdGtxk4OXhmNPczTQBl2amDBN6ZibAB0o5eF
         jPrhW1J+KSHJgzuKmzrYxu7UTUasLbpO8ZbzAHh3IU2zr29+TGdX5u1mRjkHypYDIoO2
         nLZw2aIXGpgvp0R0fgg0rK5Br3i98Rg2ZV85GdQib6BZwlTujdJhYeQxNU+VC2dxKGln
         FJUg==
X-Forwarded-Encrypted: i=1; AL+hErGHVrNYFRT4ExH2UomfdL1a9i0R0yqxH8/AAQ3bve3qDHN1Wvdg7mu0EtpgJPs6cZ4ABMKSHh4W3f8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNTa9OolTCF8Vrhxzg/cpzzRWw+4VC3uLPq1fKAecOv/FZsr42
	WKUKb+qEAD+Syl6JcyV4H4MHAU0ueX8WEU0duqzbNNmy4iES5xz6rmSl2gliwOdBL6yDcviTYW/
	m5w==
X-Gm-Gg: AZFdTZcP7gncv9kS188q5gwZNIJUAh6yxkiJlSMHTzhOrwytfq8AUQB0s4drwJBTiML
	KH9kl2NuemdT0pxM9yRyUK6aMSqjprjkNIttaaCBmMtAGaUOqWcAJOZNQLzjW9q0xo+vEt45JW+
	YY0u0+y++/2a5NuiO/tIEqIwYrNJK3H7LDWWbz/Os4fcslw00oYzM1OOgNpJxB6h3lWfv7EJDmh
	9UTlTfaMY0o7mxzUFa94U37KrUxBcJ6dwczRHD8ORoSs2Tz6ZfjUrU7POHZ/BL7b9djmbLZYR1h
	huMc77JKUXb2oZ3zjKZBp7ZyD9xG5hzOhETVfuQWnbqWDuxQxfXutpbuDbM7KibBdvqFAN1H3Bk
	IPQthnVveLX91dVKgVQCdQCwqlkl35tPeSzbFZq5/zq+lCsbgGih8mi9AtdVVXhl2RESVSGOedB
	evWgP/Re1eAcUkdllrj0UqoxkcEKoSybP/1+Ql8LjaOy6TK1HDxECBg7N7oQxIlcBa2DGmdFvWy
	J0+m+4WDUfLYyb89GzMl2Sl0qCZ1UHD+rK+dX6BZCCZyHZ6oK9dbHbCc2pg2dfm0NaSGdq8LHcG
	Iy1whRQOn1SINNTL3IwSAKiNzM5uMocFLDbkSvqLguSPoc2nHbQVSVOmW3reycLby2BT+ldd9WQ
	bkjbE
X-Received: by 2002:a17:90b:1b12:b0:3b3:afdc:2e5 with SMTP id 98e67ed59e1d1-3b8e069693emr2992465a91.30.1797176544038;
        Sun, 13 Dec 2026 07:42:24 -0800 (PST)
Received: from mac (ec2-54-46-109-165.ap-east-1.compute.amazonaws.com. [54.46.109.165])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm11046614a91.2.2026.12.13.07.42.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:42:23 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: shuah@kernel.org
Cc: corbet@lwn.net,
	rdunlap@infradead.org,
	linux-kselftest@vger.kernel.org,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] kselftest: run tests when timeout lacks --foreground
Date: Sun, 13 Dec 2026 23:42:09 +0800
Message-ID: <20261213154209.56642-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The runner uses nested timeouts when /usr/bin/timeout is executable.
BusyBox timeout rejects --foreground and exits before starting the
test. On Alpine, even a test that would exit successfully is reported
as failed.

Probe for --foreground before invoking the nested timeouts. When the
option is unavailable, report that the deadline is disabled and run
the test directly, as with a missing timeout utility. Keep the nested
commands for compatible implementations so their signal handling
continues to work.

Tested with the installed runner on arm64 Alpine and Debian. The
BusyBox path now runs passing, skipped and failing test fixtures and
reports their results. A long-running fixture completes when timeout
is incompatible or missing. The GNU path still reports a timeout
with status 124 and terminates the test's child process.

AI assistance: OpenAI Codex identified the issue, prepared the code,
documentation and changelog, and wrote and ran the regression checks.

Fixes: 651e0d881461 ("kselftest/runner: allow to properly deliver signals to tests")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 Documentation/dev-tools/kselftest.rst       |  4 ++++
 tools/testing/selftests/kselftest/runner.sh | 15 +++++++++------
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/Documentation/dev-tools/kselftest.rst b/Documentation/dev-tools/kselftest.rst
index 0772525cb..fa718453e 100644
--- a/Documentation/dev-tools/kselftest.rst
+++ b/Documentation/dev-tools/kselftest.rst
@@ -241,6 +241,10 @@ one would use::
 
    $ ./run_kselftest.sh --override-timeout 165
 
+The runner enforces the deadline with ``/usr/bin/timeout`` when it supports
+``--foreground``. Without a compatible utility, the runner executes tests
+directly.
+
 You can look at the TAP output to see if you ran into the timeout. Test
 runners which know a test must run under a specific time can then optionally
 treat these timeouts then as fatal.
diff --git a/tools/testing/selftests/kselftest/runner.sh b/tools/testing/selftests/kselftest/runner.sh
index 45fb8ec38..c51fcbecc 100644
--- a/tools/testing/selftests/kselftest/runner.sh
+++ b/tools/testing/selftests/kselftest/runner.sh
@@ -46,14 +46,17 @@ tap_timeout()
 	# nommu doesn't support timeout command (missing fork(2))
 	if is_nommu; then
 		echo "timeout isn't supported for NOMMU"
-		$1
-	# Make sure tests will time out if utility is available.
 	elif [ -x /usr/bin/timeout ]; then
-		/usr/bin/timeout --foreground "$kselftest_timeout" \
-			/usr/bin/timeout "$kselftest_timeout" $1
-	else
-		$1
+		# BusyBox timeout does not support --foreground.
+		if /usr/bin/timeout --foreground --help >/dev/null 2>&1; then
+			/usr/bin/timeout --foreground "$kselftest_timeout" \
+				/usr/bin/timeout "$kselftest_timeout" $1
+			return
+		fi
+		echo "Running without a timeout because --foreground is unsupported"
 	fi
+
+	$1
 }
 
 run_one()

base-commit: 1d31c4e963b8e341d86f218b26c75bcd1107b79a
-- 
2.50.1 (Apple Git-155)

