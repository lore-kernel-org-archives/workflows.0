Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704908;
	b=rmfON3RY4pt7Jsy/wgEsYcyi3rLjHrEeBIX+MCvdTJKiMYCqF4qR4iRYv2HAUsKJwTB3
	 Xw4EpNN6hJnVov2Nm3dPXef6/NPIGVspf5LxomewYx1Ybry3q61/ugE7ZlLCrerJTaAD7
	 UdWvLZoYZwopnFYEkJk+65lBVuK0LqpJuHf/l3rGPZP+OeN/SvJUV6ZsLM8ELHXiFPmC8
	 unaAjmEqeZYVxT4C6hCUfplIUkGd1vdgTJuW0sH1BR/ynnKqVoR5lwTQVjqFd4+TECm1N
	 fbB1SkbomqL8Di1LOBvRto2jAqXjVgJgM7VZ4p5zwObgN1qcaLUvF02cvfPjTF/LLFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=a5xk8SswT6HTUYStuUCDegnMMv75GcRVy7YOfID1/2c=;
	b=LmPE6d7zSoRd6Xz57X4WgI7Q9N4JaJVqoB1TcOw+EW7Szqb/8TMJVuu4Tu0T1xjI/4m1
	 HeYsfnhvXNT3/IYYxvrb4TfIY+MjB41h0HFRkoScvnUG8ZJAUzWen9wrGMPjOUoelDMtF
	 xZvDqgFcAp30ETrh+65LmeY5ZMq8y0gtC1CG0zHwUHnk3JppGLzVcvpbXnL4+/k9B4jFE
	 hR2b7nQDtQZU1g5rzrpnevs0VeHImbn3or9MG3ndKxJb2q6p+ydw70+49n3inpTX5con/
	 EiITkWUEgJOgRQwIIEYRhvj81CvolbxoYRq6v1UvrpiUZmhZ3gO7VW16RbrEogT1e2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aFCxcQ4Q;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC0E606A681
	for <workflows@vger.kernel.org>; Tue,  8 Dec 2026 04:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC0E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aFCxcQ4Q
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b335eeb340so29858787b3.0
        for <workflows@vger.kernel.org>; Mon, 07 Dec 2026 20:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796704907; x=1797309707; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a5xk8SswT6HTUYStuUCDegnMMv75GcRVy7YOfID1/2c=;
        b=aFCxcQ4QpY+Pia6N29gLW2rY9g+9yQif6AFk8N/2yjo+8UyjmG/8DYRcWRe7wuVrq9
         zVEVsSn5B/s2w8jCSGC8ZWfNQQ/Q08q9pbQdtCUesF3EC1mlcfgAy2fzm8rHPZb5jTFY
         mKvpG17vCiBqSH6W7TzsaxxP8GTY2e+2+UIvw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704907; x=1797309707;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a5xk8SswT6HTUYStuUCDegnMMv75GcRVy7YOfID1/2c=;
        b=FFqQUgyUH7UanIfrja6P7gz2/CvhFUe9Nf8hdCg8V9IC2LTiFbZJfHCR32z+m05l0w
         vTWcBbOEvcu8fOOXGKWXOBRlldlWS8vP3dmhBAc+Du078hhau+eBCSJodFUzVygfpBgf
         k6igG3C0DU5CEWZG9IW2fMslNuj+0LC387YfgrnOIGL9CAitazrMxHCDvCCpA3mVwUSJ
         in21aSlYC75oTmSLeNyu8RBFhxOcy5AYuiPqluzzQ26K/Ia/ngjGINtGCqcf/+NR3hdK
         1VYzyBDKQ6MJ1+61azsDrlSWbqavO2glbMB8mATrsm1auYSj1EHkAxdQofaMIN83xh+F
         DhWw==
X-Forwarded-Encrypted: i=1; AL+hErH1lc68DvjV/J+t/zGJhfOQlq1IcPpk++cMmsprmQZ6XA055m5+mbmd4yv3kO7xjlXEKlwYl9TcKfQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3K9g+W9hd8tSpGHK9ORpMvjLx8r0jrXQaQLtDtAQZR/LsYbef
	p0/DMqSsgvrXY2Cve1MkpGDaHcuFFUC6MMjKm2elbZswdHGQsZBy3hGIVU/+hFkeZ4w=
X-Gm-Gg: AZFdTZdAYF8Xu8xzZskNG5pSZx63idlLItuHkcIqC1s4R6gGbYJCstCIxAtfmRt7OZd
	+zBBO21X4ewJCY0obkHA+OGlb0S0jFX/Z5ehnjNSosJPx0iPgaCbLudCoG8ZZaQL6zfMOvfogHN
	1h1Q/m0aLGXK6NDSUxczHrsnJVS9nnnPnKHqTl3z9TcY6zfwlHwNr+0pkb+xRKljXiQlnS2KqQG
	pPG0h1eh7lBBex4wqyb+m8EI/PvZUcAXDM/00X1jX54aZ1EnkH18Jn/elSmDKBKrMj2ejx/enSu
	kwBmjEOnnLoCExIhx23FVfuynA2+27JvUumcs4EkXlMmRV7kOY9iwgAoFDJNh9S+3tyynEdaU+Y
	fFdXRcigl1WLNLUQAk7e6vVayGzZA6aRihsP3wYxo7zYpudGQIRhyD0YCpv2XeEMJQn/7jPI19V
	QzVLdTk4FdpF6UDZRh3Z9QJyufckkFwkrWK1ztJs4scz8b4XjfSgCi21ZEygT0tMspjs148xXpc
	BU8MVc68eJzxcqVlJItDHH9813UJfvWUP3oAy3TI3/c2bEZLwMHLoZUb2Ddl8L4DLkrcghccHIT
	qGm9CQKJPZTyE8i9ahy60CYxAqOyFS/qcxK1y5znlEkQDC5+qRplX17gs4aF9lUgtOrwhz8Znnj
	F8IMCJMLyGfZXqx3NmLCLEoJl3g0ZxBg/MegugWiAZt8a9+chq6A6pq7+cgyXdvRqaZzyrtepcq
	Vi4VFECOvFHju1m/fy8s5xc3JqUQv0ZQSTPkJvHubhQMlEhcpilJw+2qNc0R1Q8xuI1//K8/ntc
	UYu1zbqll1gpd28vzthjRM=
X-Received: by 2002:a05:690c:d20:b0:8b5:5bd5:e772 with SMTP id 00721157ae682-8b660627274mr46997157b3.35.1796704907334;
        Mon, 07 Dec 2026 20:41:47 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660dc3662sm56309697b3.34.2026.12.07.20.41.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:41:46 -0800 (PST)
Date: Mon, 07 Dec 2026 20:41:43 -0800
Message-ID: <a5f77ca8ab6cb3623cc95e18f4164b0b98c9d0d3.1796704776.git.chris@chrisdown.name>
In-Reply-To: <cover.1796704776.git.chris@chrisdown.name>
References: <cover.1796704776.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] docs: coding-assistants: Let Sphinx number the bug
 procedure's steps
To: Jonathan Corbet <corbet@lwn.net>,
    workflows@vger.kernel.org
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    w@1wt.eu,
    sashal@kernel.org,
    arighi@nvidia.com,
    rostedt@goodmis.org,
    tj@kernel.org,
    konstantin@linuxfoundation.org,
    ljs@kernel.org,
    laurent.pinchart@ideasonboard.com,
    kernel-team@meta.com
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Right now ading or removing a step means renumbering every step after
it. Let's use "#." so that Sphinx numbers the steps instead and we keep
diffs small and relevant.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/process/coding-assistants.rst | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/Documentation/process/coding-assistants.rst b/Documentation/process/coding-assistants.rst
index 509dbf23a099..562ebf3114da 100644
--- a/Documentation/process/coding-assistants.rst
+++ b/Documentation/process/coding-assistants.rst
@@ -46,31 +46,31 @@ Procedure for finding and fixing bugs
 When an AI assistant is used to find and fix bugs, it **MUST** follow at least
 these steps:
 
-1. Before starting, read the whole process documentation listed above, as well
+#. Before starting, read the whole process documentation listed above, as well
    as any other document mentioned in the request. Do not rely on isolated
    parts found by keyword search.
-2. Note the commit ID and Locate a bug as instructed.
-3. For any bug found that is not trivial, verify that it looks real by
+#. Note the commit ID and Locate a bug as instructed.
+#. For any bug found that is not trivial, verify that it looks real by
    attempting to create a reproducer to demonstrate it. Lacking it may cause
    the report to be ignored, as many unverified bug reports sent to maintainers
    happen to be invalid. Stop here if it finally looks wrong.
-4. Write a fix for the bug. This part is not optional: except in a few very
+#. Write a fix for the bug. This part is not optional: except in a few very
    rare cases, an AI assistant able to find a bug is able to fix it. Note that
    fixes written in the same session as used to find the bug will generally
    lead to better and more accurate fixes as the LLM's reasoning context
    remains present.
-5. Build and verify that the fix works either using the reproducer or by
+#. Build and verify that the fix works either using the reproducer or by
    re-running a complete analysis; drop any fix that doesn't work and try
    another one. The fix must not add build warnings and must pass the
    checkpatch.pl checks (see submitting-patches.rst).
-6. Commit the working fix with a detailed message describing the problem, the
+#. Commit the working fix with a detailed message describing the problem, the
    solution and a Fixes tag. Do not add a Signed-off-by tag.
-7. Identify the maintainers and lists using scripts/get_maintainer.pl.
+#. Identify the maintainers and lists using scripts/get_maintainer.pl.
    Documentation/process/security-bugs.rst shows how to do that.
-8. Indicate what could not be done. If the fix could not be built or tested, or
+#. Indicate what could not be done. If the fix could not be built or tested, or
    if no reproducer could be produced, say so explicitly: maintainers currently
    waste too much time analyzing unverified reports and untested fixes.
-9. Read Documentation/process/threat-model.rst to determine whether the bug is
+#. Read Documentation/process/threat-model.rst to determine whether the bug is
    a vulnerability or a regular bug, and leave the result to the reporter for
    review (the assistant must never send anything itself). Regular bugs are
    submitted as described in Documentation/process/submitting-patches.rst,
-- 
2.56.1

