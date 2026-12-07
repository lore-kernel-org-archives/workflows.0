Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637936;
	b=TkeXnTqOEUDbsbqqpzRUI4OrKKtKnh04gj6ZNkSTgypiX68Tb7HbRgQgN/0lNcwYz7xq
	 WXqtkJPn8c2v9MHeVOo0NG92t8UA2dXX4fxpqE2ScB2PBJskPe3xlJWKJiQWNcAIuzQ6m
	 88u6w+eiCKX+pIB9HQozkonKD7kwckttATjPY2+ucfoAkU3Ep/q8tgvLFsnWfhPNBRl92
	 I+jQTFs3kyEYzSEeHFTaN3iz1LjaZyY1IQgJeaMb3Zo0Qscny2yv0oJQaYCDhqzo5cuJS
	 rfIP60jntB1K0ARX1q/VMIiGpTE0azorzVrlmXuxex1eb8imUxFANDf53NgFMKLiNpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637936;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YCQXOfZFoBPjyRrkfPiKp6uVH9PvUyGwkn4fVQJSyXA=;
	b=Q/RMuSobG7L00a9ceSTKo0YUVqYOu72xI4tJ+KYE+ndAkkxS4Af1ojPP4mVwFS2DfQ3q
	 L9pgsf5nxHCBG9MM8QM0ZOClsp9hLmToYqaymyb0owaan63gUma/EcCGYufhYBrRge0mz
	 r6wtzI1tjAnKpxdjCKGovj3NTvWjFlNAyF4IYz6CfVvJndxuICZ62+n6xnxhZYaCMA1WL
	 0BN2SrrcLjkteoXQo0tfjslbf9RiWTCxKSErPk/U2Z4n5Zu/daBb5GXBKWk+Soctb8LJJ
	 BPSQ1Vanyq65xrBmY50cLg6UN3oOLkq2YMpLt39oZD1GVmrv0jKs4T7/hu1phrVha8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/uxuZkQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C95606A32D;
	Mon,  7 Dec 2026 10:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/uxuZkQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0780E1F00A10;
	Mon,  7 Dec 2026 10:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637936;
	bh=YCQXOfZFoBPjyRrkfPiKp6uVH9PvUyGwkn4fVQJSyXA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F/uxuZkQ6+eqk/+HvY3OkRcSnLqTByfOAeUlr1sDbvmCX17kl1egrJifh0gBfkiFL
	 4abue+IOPU6pJ5+1eXoKv/IrlX0VOHZAdo5SAt6rJ+hw56l3YrNaJLnKzJf0FAUBy5
	 zWzqTHsOHgMWrYebCHoU3U4wQF45zPQWM+lsBrGWjgOJva/SbgS0guMf6jlvdsCwRH
	 a2qx4RETJuUx5CrvQ88ck4q6CTJRSf+zfVba9IFnM5Gp4j4ygMBv1bbiRDPdV4+ysp
	 RIHqLs1XO0wZGpYGpfi3JSgdiPj3Q630y21WvzVrwwl5k8nzfevrrMRPIgsGtZnNvf
	 qRPdyob5KC36w==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xaVbB-00000007IwG-3MDg;
	Mon, 07 Dec 2026 11:05:33 +0100
From: Johan Hovold <johan@kernel.org>
To: Security Officers <security@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 1/6] docs: security-bugs: use "CC" as verb
Date: Mon,  7 Dec 2026 11:02:17 +0100
Message-ID: <20261207100222.1740894-2-johan@kernel.org>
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

Use "CC" as the verb and reserve "Cc:" for when referring to the header
field for consistency (e.g. with reporting-bugs.rst).

Signed-off-by: Johan Hovold <johan@kernel.org>
---
 Documentation/process/security-bugs.rst | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/Documentation/process/security-bugs.rst b/Documentation/process/security-bugs.rst
index b37d9ed94f6e..692d5a037cf7 100644
--- a/Documentation/process/security-bugs.rst
+++ b/Documentation/process/security-bugs.rst
@@ -206,7 +206,7 @@ Identifying contacts
 --------------------
 
 The most effective way to report a security bug is to send it directly to the
-affected subsystem's maintainers, and to Cc: the Linux kernel security team
+affected subsystem's maintainers, and to CC the Linux kernel security team
 when needed (see below).  Do not send it to a public list at this stage,
 unless you have good reasons to consider the issue as being public or trivial
 to discover (e.g. result of a widely available automated vulnerability
@@ -268,7 +268,7 @@ equally be forwarded as-is to the relevant maintainers.
 Copying the security team
 ~~~~~~~~~~~~~~~~~~~~~~~~~
 
-The report must be sent to maintainers.  You must also Cc: the Linux kernel
+The report must be sent to maintainers.  You must also CC the Linux kernel
 security team in any of the following cases:
 
   * it is your first report: many first reports are incomplete, too long, too
@@ -292,8 +292,8 @@ security team in any of the following cases:
     no response within a week (see "After sending the report").
 
 Otherwise, when a report of clear impact is sent to a larger team of clearly
-identified maintainers, it is not necessary to Cc: the security list.  Never
-Cc: the security list on a message sent to a public list.
+identified maintainers, it is not necessary to CC the security list.  Never
+CC the security list on a message sent to a public list.
 
 The Linux kernel security team can be contacted by email at
 <security@kernel.org>.  This is a private list of security officers
@@ -490,10 +490,10 @@ mailing list UNTIL a fix is accepted by the affected code's maintainers
 and you have read the distros wiki page above and you fully understand
 the requirements that contacting "linux-distros" will impose on you and
 the kernel community.  This also means that in general it doesn't make
-sense to Cc: both lists at once, except maybe for coordination if and
+sense to CC both lists at once, except maybe for coordination if and
 while an accepted fix has not yet been merged.  In other words, until a
-fix is accepted do not Cc: "linux-distros", and after it's merged do not
-Cc: the kernel security team.
+fix is accepted do not CC "linux-distros", and after it's merged do not
+CC the kernel security team.
 
 CVE assignment
 --------------
-- 
2.56.1

