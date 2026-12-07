Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637936;
	b=JnUF7EAmB/t7Ixodu7FpKaRPjWMJdIX2ti7lvUolQ1Frq5sitjzVtSvvIVyXv6l6zCPe
	 ErtdnnmOpEmtFKR/pP7VkZ1d7N+8jynQRKtoPQ6kwi8GXS+QAQdJ6XIn9jZsZ6w1irnFU
	 UGX4FHCwtqUXd5VT3U16NgCrIRH6KY6+DoVyNFkMJ13OD9rOn6tWK1JLMrC8PrqURNni6
	 Ki2gjCPuQlFsn1nfZ8fkzNWNa5Nzgw3IIPgk/Mw/Gg2HDpcrmAWKDWxly8i7EO5XjdTKP
	 quUGeSyfmQrIO1XwsV3EtHKtHgwEmpeVktoSPAhvZf/29mdU6aFUn389aIt9hIaTMXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637936;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cXaRWs1hySjSJlmyVYxjLpDJ2GoR+Z100wM1876tDQM=;
	b=c5yRWnWptB/sQboW7okvEiNhHCcf7ptpAYdoslrrLgeV6nSMpHgn3ti+M3+CtGYUcGAs
	 qEoeTpOUHzN5Ym0fv3zazNWW/olZAsHAKjtioSDrH+XmNp6mnr5Gb0hw8Z7y0GMiJ4Lik
	 zHdEIuIihEP/YxFBOO2v+oXJj49yoAYmqQqiWYO1oiH43yyElfWnlG9CDl/abUrVJyRmh
	 dgqbT/DlZAodl4bITxBQw0AdVGCgXRnjhKWYK3LR2Yw7pM3mupNJ+F4lWuG1YS3k7g9g2
	 L+Kup1MCnqFRwbYff+BxZ0y2gTsUSxXPoL130An7lct/civqvnWLKOj2xaz7BahmrKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mD3uINjo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CCD606A32F;
	Mon,  7 Dec 2026 10:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mD3uINjo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D8991F00A11;
	Mon,  7 Dec 2026 10:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637936;
	bh=cXaRWs1hySjSJlmyVYxjLpDJ2GoR+Z100wM1876tDQM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mD3uINjo2WXF71WbOe1CP6VkxDhAvMWu//tt/DTT+vocQdlJ9Cm5vh4PWFtSQ9e0H
	 sTcbAB/inFV6sHRpKr2x9G2BUYv8SpQy1CA+pjiKT5Doj758eBDuET/91vRYGCD8oV
	 4HZglsWTShKR56QKBgDSFsY/0l/vqt3+P5JdL51MmijjY/sjpdsv22EHw6qlT0E0cf
	 ZiPW+cjUwKdRSehjs65TdIBRlKmtN7nbm18pqcdtRMQgsfd2zVQv2Lb18L2qWB9GEq
	 rHum8pZVZqx5k1N1GYwbByfi7OwZc5xP1v6Yw/E3WzEg6+Dsg/nUbb7RofjtmNYLNW
	 ou7WGLUm6sAVA==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xaVbB-00000007IwN-3XL0;
	Mon, 07 Dec 2026 11:05:33 +0100
From: Johan Hovold <johan@kernel.org>
To: Security Officers <security@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 4/6] docs: threat-model: fix "process" typo
Date: Mon,  7 Dec 2026 11:02:20 +0100
Message-ID: <20261207100222.1740894-5-johan@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207100222.1740894-1-johan@kernel.org>
References: <20261207100222.1740894-1-johan@kernel.org>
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

Users not having CAP_SYS_PTRACE may not observe other user's *process*
activities.

Signed-off-by: Johan Hovold <johan@kernel.org>
---
 Documentation/process/threat-model.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/process/threat-model.rst b/Documentation/process/threat-model.rst
index 74fa17f7b411..1690cc2314b1 100644
--- a/Documentation/process/threat-model.rst
+++ b/Documentation/process/threat-model.rst
@@ -71,7 +71,7 @@ on common processors featuring privilege levels and memory management units:
   * users not having the ``CAP_NET_ADMIN`` capability may not alter the network
     configuration, nor intercept or spoof network communications from other
     users or systems.
-  * users not having ``CAP_SYS_PTRACE`` may not observe other users' processes
+  * users not having ``CAP_SYS_PTRACE`` may not observe other users' process
     activities.
 
 When ``CONFIG_USER_NS`` is set, the kernel also permits unprivileged users to
-- 
2.56.1

