Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840005;
	b=LJcdc5pzt0vHiNlkbzlVNIolS4t9wuxqAfMyPZAANAP4mt5mi0ug/AP6coDkgKvZgicu
	 xEOHPBAVYBUk7BuX9gnMAX9kjPxSSVxO/WoE8QeSlgPPfEnyOoPDpW9tNykHkZeCYE4Qf
	 qyps04Otccg+LxFYAhP4MzNK5DQqNBibNh93sp1aExdVWDqK3M0HpPhjhPCglYrhR6gWY
	 nPPA8Ebz8ih2G1oW6MUEX7GHwZKesdDCfwpfKEJJvIIth/MsRzMOixhWM0VV5eWaOBNw2
	 HqveGbX6o/X39APT76f0cgL19Hh5OteMzuX0LbzM10j6nordo3PMh5crX1W5SodLB4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
	b=wGgQojkJg0Wi9K+sKa9QN7hKqHJSPmtFJX6048bSAmB+QiJyaJLIxzyHUD7fxSx3ThmR
	 rO4GXRZZOtN0w7GiVOK/1tzcAZAEh9xT3gpyRuCCOFX19sgTnHr+Vv1E3e05pLE0KBi1p
	 EaafL/SPRMQ26h5GXq1+Eh+bz7AJ1yGEZiKgWJ3Dijf37gFb+KcJ/0OYG6yk5bI7n7OqT
	 nzEAy+3/EokVMdALxiF7NEFcKWtvUeXiDi7AHEpdl7G5tqW0bcLbcBzEuwyPKBIIvivld
	 jvzvGSY+AhC5//9EYHI4MfP4J8cXackOchBHZQFx+wcdPyQN6DggLWgWOJT0L93TtBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=INLfxns9;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A08B606A331
	for <workflows@vger.kernel.org>; Wed,  9 Dec 2026 18:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A08B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=INLfxns9
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b5981c4834so10582507b3.2
        for <workflows@vger.kernel.org>; Wed, 09 Dec 2026 10:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840004; x=1797444804; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
        b=INLfxns9TzN2qTUJEYyJWZjg110SgCPHAYbzDgCRwalSahb/7hXsLVh6itk5sfy8wi
         bZpUohctcLdtKgXTElRlrrVlNg81ec5rjoJFBd0TY6BEy1hW8p9W/dODwCr00qNMKovl
         qzwjWyx0nJjCr5YHxbIB+sUfbppLcQ9tTjBTs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840004; x=1797444804;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
        b=LEpVgRoj7m/vdHJmxHvAJv++ndV3BcdsH6lfpg+tIfOx8UICyb5sx/pM44qtBBpSb2
         eEu/XWCz+eJcO6vZhCliXxvIKnp7aFlbXUsGhSRvlhR0bqrUV9Yuca+n35Ao8WBTDPlN
         SZryHrnGSEqXXqiGX7bWTAjRLlTsbDzM4X0sR7TschXGPKNOefsrcZMfH1J76D+vI21N
         jlESoyGLVSEf2PVRNuC9Q69TTruCKIp00Q6TYPHzu9Y1NFkF4GCcwe76rQ5xTKWTOvzn
         FOfbYnUITDfyedH7J1zuXVGolmry63PBCKMwkuO2jWbmz5PGzFC4uvIpbaaI7WRgWkD8
         zysw==
X-Forwarded-Encrypted: i=1; AL+hErEpXg2Xufkjg8x+2mc0sy2M1SY0GKSWQmKbsajUV2J0xB61JZ/4E9mI/PMH1sCeGZqyOGnOvcvYDDg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9mlerkE+vl8yJTh4fnMTJKqbSWXCmdFbUlXYQ4WtRGXkKHpzi
	4dgsFdmRWJULQMpCZ3ay7B87G978Cj6NzASXATQNN5v05cH9m55G76+ZsQInnUkqxb0=
X-Gm-Gg: AZFdTZf12z7Sl2s8Zk3uj2X74uj6/Kzj2+dzZ+51Zy4Wx7cMl8ODKi7COMVj0KmpHGm
	w0DDYulKtnLgHDfux4dL7RxFJlJIce5koMKJp8+da+T8FQNCO7kpYXAGiVl2mx+YIXYFTwrdfP5
	DskLhn7+4esr2EsM9F4fBxKWHKdTqSE1ybNqZb1KJwbC6sxrl/EsF+C3Af73X4l6iZikcQaAmS/
	CpfBSp8LRC4dK4FUrrdGNG+hKR9uXFsjLO/j8qG3Zfb31Plffxrg6cquRBNthFr+not86VblomM
	mTy31ScRVvM7hvnnmxfTEy4SrTdV/JJH8lNCI2Ka7c00exiIgFkjszRboIcX8xOofOfkWgLy0T5
	cstyjRX0NHUrHMZAtrOoK5iAc0Ry9MfA4JC4AGPEhfsgIE040mmkUziZaT9bguWW7Txd/U6oqHs
	iiKeHuX4tU/Snojf/LmNUVkXYzRzqPaFvWE1twmliUVXQ9JsksgcPb+BBVTmdE8yBCFyaHcBDhK
	zlVGSXgVhex2dugO5ijnbP6xFY/GAjHStT1xW3w7iVAUeMpyjiaLPVWtkghg1oNmVGXX+AnVr+I
	OlXFa+y/Tgs2JmAFdcJ7dcLWJmjjSlxMF+P9+jkRfsx+FsDzfEcqC5XGFrutSrIThjdPx+B2Ys5
	/S6SzV4bjWCkjKwMmdjfdQU9x3tUDWDLtzKKL9xtVjw+kowsMB8WrlXWv6WlTOm4tlOt0DV/DRH
	6pySVAcbLBjNgeo9I4QagZjc5IYyw/s2b/IgPgMYapb4LHhbRB6muL7V+wb7uC9ym308k8JP1Lc
	oaMJEYmGPd5BIg9G10=
X-Received: by 2002:a05:690c:6611:b0:8b2:e86a:8f0f with SMTP id 00721157ae682-8b735a92aa4mr17748387b3.28.1796840004125;
        Wed, 09 Dec 2026 10:13:24 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736675d8asm12972087b3.18.2026.12.09.10.13.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:13:23 -0800 (PST)
Date: Wed, 09 Dec 2026 13:13:22 -0500
Message-ID: <50f394561bf564ec44fa22312dfb9bcc3468b0fc.1796838321.git.chris@chrisdown.name>
In-Reply-To: <cover.1796838321.git.chris@chrisdown.name>
References: <cover.1796838321.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/2] docs: coding-assistants: Let Sphinx number the bug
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

Right now adding or removing a step means renumbering every step after
it. Let's use "#." so that Sphinx numbers the steps instead and we keep
diffs small and relevant.

Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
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

