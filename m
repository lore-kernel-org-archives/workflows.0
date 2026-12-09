Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797591;
	b=CbC+34pvFJQW61f5Kg21dId4bmp5HdkeykpOjCm53vM9N4LRwWLxbf3ODcXtBarZ6/oQ
	 mH8FVTRjU6K29L2BC1I+b/Dju3NCQ20dzf3eRXo6jBZGcxaIFLff7o1qTAVuv3TjUMvM7
	 w0q8hdf5PdzX3BIEp1JxybVWVg7RdniHolTDy2fQJqw3ySw3csYrBjoUvAUAASX8sfKmt
	 YT2mBlvy3tEr5I4TfhqPnSUxPRe3N+XvMB1fmOQCkfxnBqgdrhP3PlfgUMfjbgkKpiJ9D
	 qcnXy0aXMSD9iMrbQ4jZg4fVhcn8KCNlQUPRIZSaB90m5OjedP79e68mXauwqT+tLvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
	b=C/kvjxEC4NFciIgJxOFcu5wDX7z4XmG1VVPwGoR1ZWgxgyWmS/23PA39ErlvB2BW/Q/M
	 +32E7ul3affnke+KIPeoHs4GWMnvcjZiw3ndXrZ0+GsJxYpYoPYHdNHo5nQCfKwB62d7t
	 7z8tpILJuc+j4DOYEJw4GD4cd4s3IVblmlSNNyQmoWu4e4Cm0dNiOqAFDpwYHBuj4mAuv
	 M92ZK1SEtffCJDFLgZer8ku4ENK3gBPo+u5Mk2kuyN2DUVyuYOufloy4qrHu8G0h1kXUh
	 1eWyssL4Cpth8yA7f5+3gPoDNeEEKR6V3GqvxtR/2CxTkMzTHTBkw/5f3Yau/CBpZOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tRFCk+GV;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1FC606A336
	for <workflows@vger.kernel.org>; Wed,  9 Dec 2026 06:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB1FC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tRFCk+GV
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b5c0d8a835so6728687b3.2
        for <workflows@vger.kernel.org>; Tue, 08 Dec 2026 22:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796797590; x=1797402390; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
        b=tRFCk+GVCiVTl4Jl6xgda5DfGx/mZywBj/QLRgYphEpGIzBvXnsWiPtOhL6IjugjCp
         Xu2KeKaM62Cpavx7nsXViFiPnCrk03UaGVHinybmdGkDsX3rTaXTBsWwzCOSwjpp6vBn
         yAWWuVeaCTwqPG9TVTAho0HimDwszSM4L52fo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797590; x=1797402390;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
        b=UVCoTIgwzy7WDeolmQ928plJoMbKa9su3Iahw9Jn4y85mf2AArqxipoWoLpvAINior
         5VVBaUcHRxbyjlEJnB/1MyDCe2W5EfuCJbtbHIDODv5VKVfC8vVXh6B6cWAlsUl5LWqo
         i9a8UCW1JgasUa00NHy8+JE6MHaRduhan+fdi9RS2maaxZMhXne7gsN7DtvUQtXoDrAV
         uEY3Bxe0o6fjmRvij04aHHyiu5R57Q4/vmn9zwLW/0iN/Vzae/EDBMqLwmHHTr5zAIqN
         616ExzKNYycWkqn1UAkkCQuP2yhaiftfxOXy8xcdAb+9lKO0aqtn6fF8d6pGXuu2CuLD
         TOCA==
X-Forwarded-Encrypted: i=1; AL+hErEKt4UrmbpaBAq1sDMd6iJPTc2ee3jfOapfWt6YhMNVeMa5YcMTEYhRnJmnEQ36Bqj71W9a7ytXz/A=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4/CX0u1J2KdZ/nSD0iRQ9Lwqo359H4mk84TPUn0cqrm0mhSjp
	GgQtPqR5bZD877D53IVnLtHjHqUB1dKXF4zdt/5MxWHPaH8rnLg/AQLUH16hM98He4E=
X-Gm-Gg: AZFdTZcGspusvY6ORHGRu12b4T6E1YLjQVGYUnBQerlAmMVQc7xjXqs2ufQrw5TYH58
	rPKpHEnLi41JM2QtilLjZSlxjzb+gQ8GbhT0dRMlQSF/sxZgHxfi4EulwjDuGFd+4ZjuyNalirK
	5CKDURkS7yRmbTzyHqr/J7ubVZ/wJTITEdRPEPuaqzCqJhgYPvyBQqZt6ON0TkK+5wFvhTjcnvw
	oOw2SC8g7VaaMA1ZMgckQuAu4p42di2eMY0Ieoun9q3sxlJhAWf4aLMbXmQ5+bF4wdPECO0X4Xu
	q2dQHR83Puwr9jVIwgTpgf9wcZm71TdkglBFZM35Mf87EEARrKo4cu6kBGko1MN/HDmzcGi6yaB
	mZaZEcSv5G4DRTNimup/HNJpurtNGtwAhFBVbeK+rJVZFaQc6QfS8V362mJmKum7W3vDNvEz2O+
	gTi63OxWgfYTB26oonC6qZrot3OB2T3Th4Vr48xfN0WQn2nh8MYl4xhgnazcJM5nqqMCsQrbZ42
	NiuMLN9eLUo4zyVbSS1m73bTc40MqWDf+MqwlYpdnKvMe1iAx+zD/p5gTO9/TCwWlGIBpq/mcgL
	4A7LjmAh5sHFioslLWtDG7nhiuOLyJSXlUMOnYeoMajy1GcX4Y2CkJQHXoxywN0nqrSQi3fQqyV
	HIX2xY36BXAkDCgHlWFETSa+5/Fq6TryJDqVn19T0Fnde+kDXiUioC7Up+zoJk0MrBaGSinZshd
	YCIPBnsSZSai27dkB3ucmFjZpCN9qkEgu5pwDfLS+vEY3F03SvSJusB3gclXrkGFmZyiXHXityd
	LY+KqB0qFNvXYm2u8g=
X-Received: by 2002:a05:690c:fd0:b0:8b4:da4e:ef09 with SMTP id 00721157ae682-8b7358b3899mr8890067b3.1.1796797589925;
        Tue, 08 Dec 2026 22:26:29 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73664d40esm6000767b3.7.2026.12.08.22.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:26:28 -0800 (PST)
Date: Wed, 09 Dec 2026 01:26:25 -0500
Message-ID: <c3f97d489b8f14c88cd9e8bf15b7f85ef9b4406c.1796791543.git.chris@chrisdown.name>
In-Reply-To: <cover.1796791543.git.chris@chrisdown.name>
References: <cover.1796791543.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] docs: coding-assistants: Let Sphinx number the bug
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

