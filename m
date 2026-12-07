Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637936;
	b=RmvHM34vjx3EY046MDlVQbrhowWwv8/HRmtN9yLduZbOrk/QCOccRZ8uer6zc/COEY8d
	 o9S5KCtARes7LlEET/t3QmK8q9FdeK/N4rcNQ16M47VGajFBA+tICY0ygaT6m098myB9O
	 /UDFeR6qq+/Fl5Gk1k0VtvgoyyJIQRLqV2ViqsoOIEFQrxcOPlmGrVv0M88mSQtZ9kJV9
	 YFau7ef5LqeqB1xomuOYOb79wiAOr0LZubw1hNCHQhlKMGPU0oL7R4wW+6AgfTwUyOfZP
	 8uqoeC+aGFy4OKTFDICRsOpOuDoo9L8Gx7PQJQrnXEPX6SMk8gO8L+iZvFy24EYGWwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637936;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1dUHun4V83mGbEW7Nj5aKJ1VJ412m1XcohKpVrAPVbU=;
	b=lw7bURkVKON3e2gZ/k7oZFBRpi4cnBu7F267Y0vyp7HokBI/SeNT7PNFA8ASp8tCQFko
	 wH1n/zHG3Hmwodw2fnyKF+tH+qVJBG77vH9xH/Jtz2IRQuyYxqTzK9tc4u8j+NNaqt4h/
	 grtwwyjoEP3zQ0RvsDzWcCuqIXPktEQ5psvbtdIdAlXPSE1qw36KPhvZl2tuPugneYY2E
	 U3hHqA8gNbqvoRltd1EuUXiD7buZRy7aM2xU0oMS8AwuWmDDPs9lqyim8cBGFdVQnEn/L
	 bbkO9YlabuOEXJwuq8byrRqUXpSCRxxsUbADy49lJEJHlzgorXErSWLfnfDCMg9a7vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJMNHnhG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D3A606A332;
	Mon,  7 Dec 2026 10:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJMNHnhG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE0F01F0093B;
	Mon,  7 Dec 2026 10:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796637936;
	bh=1dUHun4V83mGbEW7Nj5aKJ1VJ412m1XcohKpVrAPVbU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lJMNHnhGonhiSHEMKZdmc1VVZ3YU6AKlVSh7xf8u72MDSVYEFTWIUAgD6YG5H+Uuw
	 p/M5LpjWDnkjTp0Sc3VmQ0fFOa/YsXgDSq30HbqL+V4cALKwCbgLmOfz4Yy20hY3RQ
	 68upF/CT2cueGdrz0iLDev9nHSjO8/3qYzYiVNd64oAFSfRn63Qrq+TfCSsIOu65UL
	 tt7Z5aRTWK5cTjq2iI5s7jUveIUM5lH64EJql7SeH5DjNN3Zr1U/KkAdSsC9qLKOln
	 E/jHplhd+UZQjxAS25sLSWoJOPST4UQqVHqLTrFrZ2DiNdNxdNXw/q3VtFYmVJD5wO
	 aRemRdsp4Xu9w==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xaVbB-00000007IwI-3PyH;
	Mon, 07 Dec 2026 11:05:33 +0100
From: Johan Hovold <johan@kernel.org>
To: Security Officers <security@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 2/6] docs: security-bugs: clean up use of "e.g." and "etc."
Date: Mon,  7 Dec 2026 11:02:18 +0100
Message-ID: <20261207100222.1740894-3-johan@kernel.org>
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

Drop comma after the few instances of "e.g." that have it; add a comma
before "etc."; and add missing periods after "etc." for consistency.

Signed-off-by: Johan Hovold <johan@kernel.org>
---
 Documentation/process/security-bugs.rst | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/Documentation/process/security-bugs.rst b/Documentation/process/security-bugs.rst
index 692d5a037cf7..bbdf39d4bd3b 100644
--- a/Documentation/process/security-bugs.rst
+++ b/Documentation/process/security-bugs.rst
@@ -14,7 +14,7 @@ What qualifies as a security bug
 It is important that most bugs are handled publicly so as to involve the widest
 possible audience and find the best solution.  By nature, bugs that are handled
 in closed discussions between a small set of participants are less likely to
-produce the best possible fix (e.g., risk of missing valid use cases, limited
+produce the best possible fix (e.g. risk of missing valid use cases, limited
 testing abilities). In addition, dealing with private discussions on patches
 adds much more burden to maintainers who cannot follow their usual process nor
 benefit from their usual tools. For example, many subsystems have CI jobs
@@ -88,14 +88,14 @@ information is helpful.  The following information are absolutely necessary in
     consider a fix as effective.  This includes both a way to trigger the issue
     and a way to confirm it happens.  A reproducer with low complexity
     dependencies will be needed (source code, shell script, sequence of
-    instructions, file-system image etc).  Binary-only executables are not
+    instructions, file-system image, etc.).  Binary-only executables are not
     accepted.  Working exploits are extremely helpful and will not be released
     without consent from the reporter, unless they are already public.  By
     definition if an issue cannot be reproduced, it is not exploitable, thus it
     is not a security bug.
 
   * **conditions**: if the bug depends on certain configuration options,
-    sysctls, permissions, timing, code modifications etc, these should be
+    sysctls, permissions, timing, code modifications, etc., these should be
     indicated.
 
 In addition, the following information are highly desirable:
@@ -149,7 +149,7 @@ handle:
   * **Impact Evaluation**: Many AI-generated reports lack an understanding
     of the kernel's threat model (see Documentation/process/threat-model.rst)
     and go to great lengths inventing theoretical consequences. This adds
-    noise and complicates triage. Please stick to verifiable facts (e.g.,
+    noise and complicates triage. Please stick to verifiable facts (e.g.
     "this bug permits any user to gain CAP_NET_ADMIN") without enumerating
     speculative implications. Have your tool read this documentation as
     part of the evaluation process.
@@ -175,7 +175,7 @@ ignored.
 Use common sense when evaluating the report. If the affected file has not been
 touched for more than one year and is maintained by a single individual, it is
 likely that usage has declined and exposed users are virtually non-existent
-(e.g., drivers for very old hardware, obsolete filesystems). In such cases, as
+(e.g. drivers for very old hardware, obsolete filesystems). In such cases, as
 well as when the issue is clearly trivial and publicly discoverable, there is
 no need to consume a maintainer's time with a private security report: just
 send the fix publicly like any regular bug fix, without the reproducer.
@@ -389,7 +389,7 @@ After sending the report
 The security team and maintainers almost always require additional
 information beyond what was initially provided in a report and rely on
 active and efficient collaboration with the reporter to perform further
-testing (e.g., verifying versions, configuration options, mitigations, or
+testing (e.g. verifying versions, configuration options, mitigations, or
 patches). Before contacting the security team, the reporter must ensure
 they are available to explain their findings, engage in discussions, and
 run additional tests.  Reports where the reporter does not respond promptly
-- 
2.56.1

