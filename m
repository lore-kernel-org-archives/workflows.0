Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682040;
	b=00N2vYpKPaKT2QylIblodGYnW/9TdBX5TRpMdHapghNLuoQ2s9SkNRcHjp4DXeH67svG
	 ReBn3n54VlhpkOI0LivheBnbz5p/+Vpzebdd5FDRQQLGvMoETAmNDBms2cjB6Scn+nskd
	 5C69l9NXHdAGPDwEOiuxsW7np72mHX9l36xzVnxIiY8VjwBnWOEsyeA/XQESdFwK4Imnn
	 FocBcUdrNMW+eoICmbyoNTi+4gzjmG5jF6CnwFIqC6gblquY6lG4Cb3DplkwsHsriSzA+
	 JFNh15oD2iBtQW7y4NxO8B/Dj5Tz6mgmMzcaasjRuH5JIzv/UXabZ2wRS8ldb4mUAkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682040;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bVOiVxu1bqShgLWW/HT2m22yS2CbMEReQIovD07zMic=;
	b=XVVdZ97p7iC9ansWzQea0aF5d7cbU6nUIOS3e9wtKqHYxYZX0lBj4ATO/Qhzt4SyzyH3
	 BNGUE3oKhjNNPfF7JTMvKv9iMq4VvR7+InTme4SbD+tu9OA6pcFOCPkoPQUbpy1ItbhjJ
	 qPNz7IYVipAMbHaSdru+Ztz3XGuCqGiYfM12E9Xv7zh/IVRgBgSROhg90KOo+W09nQkwx
	 nUiEg1Axj6RDzVUnNGvXDRB+XcWS8ACMmUvSiz7j/ebuOVCIg3VX+7zQE/4sQp8uyRL51
	 mVw/N7tDD0lVm9FIev6NSYbY9ab4gJbG6f/rOFSQDUKufA8q80IbtXcnAw3IY5m5T9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lP3i1HPi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDE2606A32F;
	Sat, 19 Dec 2026 12:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lP3i1HPi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 685C31F000D9;
	Sat, 19 Dec 2026 12:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797682040;
	bh=bVOiVxu1bqShgLWW/HT2m22yS2CbMEReQIovD07zMic=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lP3i1HPi1j7nFxtQGcb+w9/yqW+sXpybvP34Thz4N1uEs9oZsahglWy2IXheOjzcf
	 cmDfolA4pkvvfh4ePTLl7PyX6Yd0co/QSc1hv/ka+SNkaKNTpPw2yK+X/8+THcU0mM
	 bHo1WGaGG3OAHvkhP7/fbmogPQy9so7HIenorHHd6INhWLf43P0EfrkVyWp59ZiR9B
	 J4/0nkHYjqKnagV0MbYyJp1s8EWrURpxpGEnqhWO0jTeKMWg6y7Yj/FBFYTon6EU60
	 /zK4w4Iv2ohdAsMjVdUzHsAiz8kF1hrOhenNHF1tIjNoBloB1PWHWVV4cZ3bJcfKpT
	 /EhqUZX0RIK+A==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xetDZ-0000000EP3S-2KW5;
	Sat, 19 Dec 2026 13:07:17 +0100
From: Johan Hovold <johan@kernel.org>
To: Jonathan Corbet <corbet@lwn.net>,
	security@kernel.org
Cc: Willy Tarreau <w@1wt.eu>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH v2 2/2] docs: security-bugs: add key points section
Date: Sat, 19 Dec 2026 13:06:22 +0100
Message-ID: <20261219120622.3432828-3-johan@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219120622.3432828-1-johan@kernel.org>
References: <20261219120622.3432828-1-johan@kernel.org>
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
index 549bf2c0e2ff..58970fee2dd6 100644
--- a/Documentation/process/security-bugs.rst
+++ b/Documentation/process/security-bugs.rst
@@ -8,6 +8,17 @@ like to know when a security bug is found so that it can be fixed and
 disclosed as quickly as possible. If you are a maintainer and received
 a report, there is a section dedicated to you below.
 
+Key points (tl;dr)
+------------------
+* Always verify findings against Documentation/process/threat-model.rst
+* Always verify findings against mainline (i.e. Linus's tree on kernel.org)
+* Always include a patch (in git-am format) when sending LLM-assisted reports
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

