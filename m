Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897940;
	b=R/5h2xTnjnUeFQn6eSbMyT/DtjPhhJcB7lq7FnRSA1SFV5Eff77toox2ozGad9xYPrTO
	 u96nWg7AMlXaT+2R5QvdgiXED0r4eSaPLcYUuDvmFbcUJKVIOIxc1a3PJu/83QVu/3DAt
	 2yHcq6WNQzOL5pphMG/MRg4P4+kP66ToIMCv2TNgPaI0uxfUxcgdg0IGsFDKFQNw/+1+G
	 IDRcchrl7OL2/Vc4BbNmNEHo/2znIE/dcfb9bkTnwqP5T0+M8y3lJ7bFJj/D6tU6izGVa
	 ZpKWjnx9cuAppq+nxj21MuhdAc5c5nRB4DL9Y4IcQLdO1babmp/N83wjXYEclWjTL3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897940;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BiqbXlxN/CszrsdSlkkAWHTnjxdPggT4UAOctZOn5dQ=;
	b=1asHyI+q/CkuwCK0QBzQURJpwIGfXbhf9XY7bXWxPnv7qqkpFQYKu+M1e//O0L/dc+GB
	 5mn/h94TS2iz2Yys+9SQHuddzAcgaDEEKlE/SuvDB56oFG2jttltppdMlBYbOEU/20Hw0
	 +j/iJmLe3xYa3sn+HHbhBLoj+sAqPJbKur7jB94otHq/XvP8SEq1qg6pZwRqBet2WG/EW
	 kZhBnNRggeilqzRbv4VtxzVKoZnQHFYzsc3QZeInRJJNrO5qV1thy3Rn3Zrw/2XWxQmcC
	 2NIKC9IjXKVH7vlBtA2clAQft3/+pWEyNHOndXhB0rKMzs5cF11sayExmbMaHIGnRCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evooKClg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8527B606A33B;
	Thu, 10 Dec 2026 10:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evooKClg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1939C1F0092B;
	Thu, 10 Dec 2026 10:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897940;
	bh=BiqbXlxN/CszrsdSlkkAWHTnjxdPggT4UAOctZOn5dQ=;
	h=From:To:Cc:Subject:Date;
	b=evooKClgPW+tAu4+5CBpZaQRdpkHXQWZSa6Xwlcqlyg0464jKWbsQCWfnH3ySVPPd
	 pADeRSZVCA/LjnjBrkPohKggu29PlkjkfIrZMSXFhNelv56QbxMYrtxGt5TI1w2PAD
	 2qWUXk2iMVbgiM2A3rBWxsaP4fGXT8S1FHVXQjSQ5JcPRZ5qT45iPhF96XXiynfXcH
	 quNvytz64E9mZu88T5A/Oik4hf8n5brmEqEyC0/jbJar6Hvm8hxylFZCapB3kZtBt+
	 vXavNnfVo4hc22BOOaf0Zb9pKeRFtBl9WV8miHha09FpGpcTMtMjLdyo1ctUTEBjgX
	 OIZc9tdA6cqGQ==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xbbEn-00000008ZZD-2OMa;
	Thu, 10 Dec 2026 11:18:57 +0100
From: Johan Hovold <johan@kernel.org>
To: Jonathan Corbet <corbet@lwn.net>,
	security@kernel.org
Cc: Willy Tarreau <w@1wt.eu>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH] docs: security-bugs: add key points section
Date: Thu, 10 Dec 2026 11:17:55 +0100
Message-ID: <20261210101755.2043272-1-johan@kernel.org>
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

Add an introductory key points (tl;dr) section to highlight some
important but commonly overlooked instructions when reporting potential
security issues.

Acked-by: Willy Tarreau <w@1wt.eu>
Signed-off-by: Johan Hovold <johan@kernel.org>
---
 Documentation/process/security-bugs.rst | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/Documentation/process/security-bugs.rst b/Documentation/process/security-bugs.rst
index bbdf39d4bd3b..cec8def3f013 100644
--- a/Documentation/process/security-bugs.rst
+++ b/Documentation/process/security-bugs.rst
@@ -8,6 +8,17 @@ like to know when a security bug is found so that it can be fixed and
 disclosed as quickly as possible. If you are a maintainer and received
 a report, there is a section dedicated to you below.
 
+Key points (tl;dr)
+------------------
+* Always verify findings against Documentation/process/threat-model.rst
+* Always verify findings against mainline (or latest kernel.org stable)
+* Always include a properly formatted patch with LLM-assisted reports
+* Always send reports in plain text
+* Always CC maintainers
+* Never send exploit information to a public list
+* Never CC the security team when sending messages to a public list
+* Make sure to read the rest of this document
+
 What qualifies as a security bug
 --------------------------------
 
-- 
2.56.1

