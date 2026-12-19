Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682040;
	b=ChrUw74URmv075o7zVHaYRuIOm2deafkl/Nm8NWVNB0vprswnDtW/Z4eGj1SsSeStZvd
	 s6N3UbcIt345RxLsSZaqWiDDVupJvolPzwsJWELz9V39edEpFxfSeBLDOH78c1NLdk7aw
	 uTJMS8J5/oGSiBVRjL6RQFJafAsEuxjjzd6eu7Z+ZQ4W3hRbKbQ6THczCwTvIGBalI3Ip
	 Lt2sbFqEV4/ZmQ8baBWSE32Uexs7RokqF4RjjmIVsEhcIqbsT7z1qEbIuFiqUKb7m/Jez
	 UD5Jvye31yWliqFJh1wAdPbqRR/KX7CLYDuQHFWBcH9YJqxPNv0ZQT37d19UeMV9EZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682040;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=atPNjDBGaorAVdili53MbR331pzP4ukEXhbKGAkaeFA=;
	b=dmhhskYK6G/ca9Z54RkG421KYQ9EPAzriLQhCakQ5km62rC9DInF0+xVcbvqqlVCWKOC
	 mlOaWDetpKjFSi0lBlIIX+s4pmRHy1pAs9Z8iBxTL5OkredLhh7XkFwIPlVefgveQpW+5
	 N0YjC1gcshlFoQYO3Yn1YB8q3OrdJVSH9XR8MF02ptRZ/MdhJKRLrcMx0Jljm00/3K5IL
	 tbsnENvlJo1gPjMw6jY20fxw/qH6L+NfodnLFm0HJXadyb72dTAz1AUq2iaNJRrdLRjxj
	 ODImAQLh7jFf5/sikM0Bx4ri2fVPCmTsFjg2ZXbUQWEgfnfz10HISLfSM1vbctuGgSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQYKe25U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926EE606A332;
	Sat, 19 Dec 2026 12:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQYKe25U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D68C1F000DA;
	Sat, 19 Dec 2026 12:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797682040;
	bh=atPNjDBGaorAVdili53MbR331pzP4ukEXhbKGAkaeFA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lQYKe25U4aEd0zgpMYUPPbrkH33GUO98jxUfDsanxlaqhmTCGmtgFITaq9rxQNw1e
	 fQ0uch6lCFl9loOmd6/27i2HQzZa0pcmS8TiXPo2qQnRb+pLXbSipVsi0DgJ3YxCKJ
	 NVuCYEOp8TzLQW2qoh0HXCWmw4xEdeuRTpuCRdvBjOC5cFD15PPFBymYvqheTo0b5o
	 1gqkctSL8BTk9RGoiKEwMWyZWus3kM+YMoCi1s5yshunzAahiVH2FPMDDx7+g2nUxP
	 nk55M5JUQ7X3X0178tSgZtz+oynFAIWt7R1bZa6EeXLZARQtDUPF2GAk9MbWtVR/HJ
	 XUXxAQIOv5J8Q==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xetDZ-0000000EP3Q-2HY9;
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
Subject: [PATCH v2 1/2] docs: security-bugs: always verify against mainline
Date: Sat, 19 Dec 2026 13:06:21 +0100
Message-ID: <20261219120622.3432828-2-johan@kernel.org>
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

Potential findings should always be verified against current mainline to
avoid reporting issues that have already been fixed.

Security fixes should be sent on to Linus fairly quickly once merged,
but a diligent reporter could also check maintainer fixes trees (e.g.
net or tip/urgent) before posting.

Signed-off-by: Johan Hovold <johan@kernel.org>
---
 Documentation/process/security-bugs.rst | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/process/security-bugs.rst b/Documentation/process/security-bugs.rst
index bbdf39d4bd3b..549bf2c0e2ff 100644
--- a/Documentation/process/security-bugs.rst
+++ b/Documentation/process/security-bugs.rst
@@ -76,9 +76,9 @@ information is helpful.  The following information are absolutely necessary in
     kernel.org (such as distro kernels) are meaningless to maintainers and
     will not be processed.  A significant part of reports are for bugs that
     have already been fixed, so it is extremely important that vulnerabilities
-    are verified on recent versions (development tree or latest stable
-    version), at least by verifying that the code has not changed since the
-    version where it was detected.
+    are verified against current mainline (or even maintainer fixes trees like
+    net or tip/urgent), at least by verifying that the code has not changed
+    since the version where it was detected.
 
   * **description of the problem**: a detailed description of the problem, with
     traces showing its manifestation, and why you consider that the observed
-- 
2.56.1

