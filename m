Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404812;
	b=PuALTQ0MO51LQ4qsC8O1G1Hvmd5H3dcuYcCTOASkJNzkxWvSxMq2Zo7N717bj7dVCc12
	 +8roMX+hdxolPCokUIylH1mFw5HAjg+EEU2ru+Vc5DSONnFlMzKhlkkaNNSnOBa/qw4Ce
	 2Bv02lXRQL3U+UUPBHosMpNxvwbW9CcC4a3AJdJVgDZAvbEmOhLO87z38obxX/cs+245e
	 gWfqdl1uSUtjRfQaxuK9Co1r0Y6J3vLG/9mpO9CX29vL9XHFq1WNr0gLSx4u6I7N0SCHP
	 9YwZVEHUm2JaLs81ej4OwMiO39yLjs2xHbRCNtQkjxAYOem13oaydd0hs9mf0lxbrJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aockRk5gpPpGOy3PHTavRky9xm2g28iuDaK/httBvYs=;
	b=yGAk8dfKDzKZhDCeWyYE3guhIgliw6QNxxLjegso9PaE/lqBY5AgJhwW8KApzSrgVsj+
	 qEUUQyzGdjf5MHYXhe5arVp447whjIdtCnCLQ55y5UhhGbMAdx2/S/kZmOctz4RN00xb0
	 5ofJ1Pi1WYyEJDwvICuUMrT66zNhu31HNE1ynxlg+b9PH5sf0pKhPPzv+j2SB6WNjecuU
	 StTiET7q0TFthoGB3b14gfNVQtMKaDXrgWgdRj6ZjtqCiNtDYK/urPtXW2Sa/y7IIUxb3
	 2rOmgYlzBD8Cbbz8VWbK4ovj+tb66nb96K8CqIDYg+khYbHLi59dTdSLRGVydO28Jmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZc7Bszi;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F1E0606A334
	for <workflows@vger.kernel.org>; Fri,  4 Dec 2026 17:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F1E0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZc7Bszi
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f05b465cd1so8906115ad.3
        for <workflows@vger.kernel.org>; Fri, 04 Dec 2026 09:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404810; x=1797009610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aockRk5gpPpGOy3PHTavRky9xm2g28iuDaK/httBvYs=;
        b=TZc7BsziCxP+QMw4vzFXpulZQQQ8C3kIOUyORfig8yv7SKsX5wCYBEEBvj+mTvrv/Y
         kpk3kKSoeIPDmkOADEjnZkztVN7PUDm0MmvPq07ErIPpuvFZLFt7Qql3OmpmkhLY6Rhm
         FdbM4SxZ8bCU5lbnUbOAe+wrzhKvQJF/FoAZabvW5nEgsx97uGq2x0+T3Eol3yYuJr79
         ny+wu1DKSOCCUIe0iGQylfrFKlYQJ6TZ95DFoj9MF4t2zUkCdziKSkqixS8m+lgy5ey9
         bxMvkQJQKmtpkP//E+d/ChD7uMf43s7a8MjzlfegHDN3rp+5//UBwDZVUyLIIfmYndRb
         Kq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404810; x=1797009610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aockRk5gpPpGOy3PHTavRky9xm2g28iuDaK/httBvYs=;
        b=GhQf6viP9z2BhrSPSwJFWfXUjlYBT0GTPxwVcuZQN5TF1GEPzrq8Lh5ieNYNYg4RTR
         c9fQ0zcTqN+zxot3iRhpENIJ0B4TxImKrjZOp2wrOVoZFHBpQvpts77gv9pWd2kExTpZ
         7Wf7+EWIACO+mA+8FtSk714ja3miKwqrXvC7terC/8EcLu5YDw/J2Ngo/4HxfIQCqIXM
         6puuMJS+6m4vYBUN4Fmje61lbVx2bbbYyCO49lfiHT7rBaj1hahRmNgFY6dSVku81eMM
         xIjgOq/TnmAZgdcRnJPFW18k+5b0PKps5wVW2v2tw1Oeu6wOapKMtQFrcUh2il3wPT1+
         8HGQ==
X-Forwarded-Encrypted: i=1; AL+hErFFN/ZXKyA5Li24SLCzkRlBvduQlsCm8NJjtXXRB88sY4BgvU0nN3fWJNF34enWlb7Ze2bYeiWzPnY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2Q1PIESQmAzGd6rD1sXwLF+DpvmQfxT9qX4suk1wUoojvx2nJ
	augtEGzUvjPSmMO8cipItt+zoGXuDt65gips7Vyk4GFq0dtBygEKKZJA
X-Gm-Gg: AZFdTZdReRSal55hi5/CjtAlgOZJRz2jwfi/oGLe2QwiKNMHtIp48PqEATnbF2sXhzl
	gn+MXB/oMpClpyOduJ3QfVhB5k2tj/RfoKhYiNZuMgIWIA9CXIAAp2djE60VBtXKnkjka7FQI+t
	7f4DRLLeV0WroMxzFqLGKZJy6k8CK0Yi8aqDCKDxjAM3ZSbB/oPO30hEi4ARls+pyMpXA+Mka55
	OM3TVsgaZJRiuIRg950ZuprqtgZJIdgm9Ez/8BbgfCaq3WS6tF4cDktoev6y6pwghq3K8Q34+6N
	7kCzLy3Igx/y8ENLd/QhAssEOF9hsfWW6iKeFXPZ/TDmIK4WEhH/2ztl0JAfJylGgif/HxYELUd
	/XAcf1NKPlPLjEmJY4zgWk6XViwJ8/PLAzwdD0RzOYn4bgf1GQtpnkZllj7snq+7veKz7OWN/YF
	Y9bsgVq1xMKw9j7b65vVGYYb4zVyr8W5czm2L/c1JROEg/Vz2pqL7Ires1h1EcWEtrr2J/EejPU
	9/IeqTGvEiWgXtMnIH4HjTv2xknTFrRi+tDeJ1Z21KU5KK7Yt8638avPHbpjGdPQsE0PjZVjcQ8
	dVSlNWFDMVpwhlB95rXURURO5sgrc9FAUqmv3Z/pq+euOqM2bj7bzYK2MzybOSP+lck3KPSvQAi
	iXyqih9onUETIcmXV0mK+6cU1zc3XZKZi4LhWNnJvpGfsqBl7iBH0/Mnwe7Sakb0GoQ==
X-Received: by 2002:a17:90b:3909:b0:3b0:ae41:2711 with SMTP id 98e67ed59e1d1-3b5e063ee26mr2088130a91.24.1796404809321;
        Fri, 04 Dec 2026 09:20:09 -0800 (PST)
Received: from fedora ([103.159.72.81])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddabfda4sm5145515a91.0.2026.12.04.09.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:20:09 -0800 (PST)
From: sifat <hakim.shifat@gmail.com>
To: shuah@kernel.org
Cc: linux-kselftest@vger.kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org,
	workflows@vger.kernel.org,
	sifat <hakim.shifat@gmail.com>
Subject: [PATCH] docs: kselftest: fix nanosleep test selector
Date: Fri,  4 Dec 2026 23:19:44 +0600
Message-ID: <20261204171944.109174-1-hakim.shifat@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The installed selftest runner rejects timer:nanosleep because nanosleep
belongs to the timers collection. Use timers:nanosleep so the example
can select both timer tests.

I identified the mismatch with assistance from Codex and verified both
selectors with --dry-run after building and installing the timers
collection.

Fixes: 4c8511317b4e ("doc: dev-tools: kselftest.rst: Update examples and paths")
Signed-off-by: sifat <hakim.shifat@gmail.com>
---
 Documentation/dev-tools/kselftest.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/dev-tools/kselftest.rst b/Documentation/dev-tools/kselftest.rst
index 0772525..68d0f27 100644
--- a/Documentation/dev-tools/kselftest.rst
+++ b/Documentation/dev-tools/kselftest.rst
@@ -219,7 +219,7 @@ To see the list of available tests, the `-l` option can be used::
 The `-c` option can be used to run all the tests from a test collection, or
 the `-t` option for specific single tests. Either can be used multiple times::
 
-   $ ./run_kselftest.sh -c size -c seccomp -t timers:posix_timers -t timer:nanosleep
+   $ ./run_kselftest.sh -c size -c seccomp -t timers:posix_timers -t timers:nanosleep
 
 For other features see the script usage output, seen with the `-h` option.
 

base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
-- 
2.56.1

