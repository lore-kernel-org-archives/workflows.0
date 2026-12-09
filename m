Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840007;
	b=i3ub5EdXIiiXfR2Kosotvbw5zLnXriD14V6sjX1l9YmTnwMHON5+SZDXzyPVXltkwhtB
	 RVeWJkvv6RewUd4+5pF49FJHVMGHHurpRiYGJwJ8Lcs/3KhE0u4Uxmyk0V3oFWQa7hYy6
	 SLnmHGEOBWGT3deQQB1dLRdEvBYLOnCt29FH0+/xB5BahEkc6zOKjT2iJTKHx4jTAZG35
	 dhRPXXl1tc/EubhTArcri6kY+Pb/Ru7HsmnYBfONnyl6/yArYIrMWYgMAuOFkxmW6Hiif
	 3+kIu/HlZJ4s5n0xqtsghCtCd5ggpCsN+4ePidRCLCKTcwRyF+RIkH7slLWLwEhSBTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=U6XUo9iynAUYmZxKOEK54r6EXS7BJWxT8enqNn10KF4=;
	b=zi1klqMHSmhqkZW2uVihLT0gNOiu2wjmDtUQrxggvYUwQRcPkm8ikoc9EI67plaOAzLX
	 MaM8D5li1AXcntPsEvvGLYnq1/H+yeesJX0Q50adtxTAoWy97WX3n4XMnZs2elDjPZfDK
	 GK7GjCyTJvxI9dVqDpeq7KTm4T0GLOtEWRIZ79jHzd0918v18q+aRLQ74tg0McF0HDCcL
	 VW5g+ZVK3KwLTTEtZxa/eypdeisM9iDqw2DOdlbDVcA/N28ylCp8s7j785jghL+LvzvzQ
	 B2x7C0myUTMfKmXqRcm53Aw1CUb09uarvvtL0NrgFG31Tt5wafE7+x97hx7IaQjsH5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bTm8R6S3;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25B1606A689
	for <workflows@vger.kernel.org>; Wed,  9 Dec 2026 18:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F25B1606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bTm8R6S3
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db89857abso1413793d50.0
        for <workflows@vger.kernel.org>; Wed, 09 Dec 2026 10:13:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840006; x=1797444806; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U6XUo9iynAUYmZxKOEK54r6EXS7BJWxT8enqNn10KF4=;
        b=bTm8R6S36H14rBUcSPDLRGJldUjHuQjLf92frOxlENSrc647H/fuYtYzIklOnm4kmp
         DkS5oeXeZQmhLLgeRdQWYL8gd5U6qDysW/aHxvJQNJtPGZx94KhQE0VHsmIOTQEI2zmM
         5pvHZ04erTn6DEu9MZl9wJgNmxrn/ghokUKrw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840006; x=1797444806;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U6XUo9iynAUYmZxKOEK54r6EXS7BJWxT8enqNn10KF4=;
        b=EqRmx1PeiA0I+reo2nSphdVXsRE87a0mkL9nDtuy+BtDrW4jm4HW8xLOXj5UhQ3Teg
         zjtFsKD0CUr7gFrkaBe+nYLev693UC07p6FVBNQlqUzjbNYKl2YF4atbi20osqvMxf8B
         awDWDvyPTmlyfaLQ4BVLpx2vMoZ6p0fgFwPvamD9bfsP1onYZmdLQLHBtYvpVPSyn68m
         F0FQ9IG25MNJxYsm00S2ixFdc0gB1q4gjlUl4CneOUnLv3BgUxDnCh1F7BUMPkciQ5Iw
         JeHtdtW0j2TQ9X5aafTbZW2yUa4KLbttwYfSpRyjModDd/LBH5NsvR1BRNuQVeDpC3A1
         9Gwg==
X-Forwarded-Encrypted: i=1; AL+hErHaYitxSh7uaF4k8oX7WguYEp2zFtrGU8+YCTZ3X+RK7coS185KSiwURXE3GPbYw40TVnMg3Ef6iq4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IIj3hmmHGdb9lkgOiHGkOCX4ZqrcTjXSiNFZlHCttbU/YNHvK
	BpbyxBQcI22tq9ijhOlKwxVepF9/GiX7Dr1yXvUO+/3p5wDWS8gc6+xIh/bV4U5TJ6U=
X-Gm-Gg: AZFdTZf32cD/wbpbTqprZY1xGIu6uCf7Ve4QxAn7T8DrLNZZ4N+6SfcPH3C3yAjQbug
	k1W+v4E4Un3AbzSQmkI3DQZSfNriX8m/2x15uxgpPzmX5hUXePM0ycQ+G5VefDVK4u0DwS4+bcx
	22isjB45ku/2r0+QdlbO09+PBy2C3jOvA6j6v9onoXtMzZ+1JUH2DkwMMv6NeOvT0/47wFpmIKL
	Ei51G1DSzh4VRBqDBae7F6Zn3M27XxnwkYpchFiEE/IngN83uyzf9y5Tqis18gkPBnUTJGGIcAu
	mZLD76qLDsHaKPkIz2711gULb0UcHXKEHaGkyy2chjyIR73MDgE7AXcSER22Z5HuYW69DuyX63J
	96eVj2lSdwC7B1pAL6gTt1/LgMlPH6V5+2sZVINQt37FejHFxiFt+bVdmvrmGaIFU4IzYYwvNVz
	0NrQVwe5Nu//ymltZx9rmAOPJO1JsbRZSkhAYuGFFyeaslwHIcv6BBPi8n+9fl7papMLsKiSxYw
	LWIY8xsRrL/yE5OCa5hi7OqAw/HA+4IKKL9mJPLN92ZScf9eB8wXPG5CC5zs+XBzLxlSFjGzDCV
	pRkxwnNyqN6X/lbDQcCtRa9qm1gIiI8+PB1MNFwhEP37aVABRJ/nyr5o7tUrJWdHu040mT4iBa4
	ktkZGL5uM9NdrRydvhg6FfW53DLIjIxoK/SkNxaYE86EnEO37BLLiw/EhUqmMasKFrbKgeZXIDK
	VmOSnLZ1xj8m/6wrTAG21+Kb+TyLfTP1RpYphc5P50T2QrrEpJU/KL6HtE6I2ahaWPgUA4FERDN
	xiYEojgP3mTkZczGjA=
X-Received: by 2002:a05:690e:1509:b0:67d:b08b:efa0 with SMTP id 956f58d0204a3-6802db16fc9mr1064826d50.133.1796840005956;
        Wed, 09 Dec 2026 10:13:25 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cac6da0sm1677767d50.7.2026.12.09.10.13.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:13:25 -0800 (PST)
Date: Wed, 09 Dec 2026 13:13:23 -0500
Message-ID: <bdaf63c4b6e0df3f95fab4ec406813a4b9396a00.1796838321.git.chris@chrisdown.name>
In-Reply-To: <cover.1796838321.git.chris@chrisdown.name>
References: <cover.1796838321.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 2/2] docs: coding-assistants: Tell assistants to search the
 lists for an earlier fix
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

This would have helped recently with a sched_ext fix [0]. In that case,
the LLM checked that v7.4-rc5 still had the bug, wrote a reproducer and
fix, and the patch was applied shortly minutes after it was posted.
Unfortunately it then was backed out shortly afterwards because a fix
for the same bug had been on the list since May and was acked in June
[1].

Obviously this isn't really deterministic, but in my tests with a few
existing pending patches that aren't in the tree, this does seem to
cause Claude Code to notice that it is doing work that's already on the
list.

Link: https://lore.kernel.org/r/20261204093507.424049cf@gandalf.local.home [0]
Link: https://lore.kernel.org/r/20260624091648.271891-1-quzicheng@huawei.com [1]
Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
---
 Documentation/process/coding-assistants.rst | 35 +++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/Documentation/process/coding-assistants.rst b/Documentation/process/coding-assistants.rst
index 562ebf3114da..cabdd16f6345 100644
--- a/Documentation/process/coding-assistants.rst
+++ b/Documentation/process/coding-assistants.rst
@@ -54,6 +54,41 @@ these steps:
    attempting to create a reproducer to demonstrate it. Lacking it may cause
    the report to be ignored, as many unverified bug reports sent to maintainers
    happen to be invalid. Stop here if it finally looks wrong.
+#. Before writing a fix, search the mailing list archives for an earlier
+   report or fix of the same bug. This is important, because patches that were
+   posted but not merged do not show in the git tree. You can use::
+
+     curl -sG -A 'coding-assistant/1.0' https://lore.kernel.org/all/ \
+          --data-urlencode 'q=QUERY'
+
+   which returns a short list of matching messages. Keep the ``-A`` option:
+   lore.kernel.org may refuse search requests that use curl's default
+   User-Agent. Combine these search terms:
+
+   - ``dfn:path/to/file.c``: patches that touch a file
+   - ``dfhh:function_name``: patches that change a function
+   - ``abcdef123456*``: the start of the ID of the commit that introduced the
+     bug, as used in Fixes: tags (keep the ``*``, because tags may use more
+     than 12 characters)
+   - ``d:YYYYMMDD..``: skip messages older than this date
+
+   To read a thread from the results, use
+   ``b4 mbox --minimize -o- MESSAGE-ID``. If b4 is not available, fetch the
+   whole thread as an mbox directly::
+
+     curl -s -A 'coding-assistant/1.0' \
+          https://lore.kernel.org/all/MESSAGE-ID/t.mbox.gz | zcat
+
+   or a single message from ``https://lore.kernel.org/all/MESSAGE-ID/raw``.
+   MESSAGE-ID is written without the angle brackets.
+
+   If a fix for the bug is already pending on the list or merged in a
+   maintainer's tree, stop here and tell the user about it instead of writing
+   another one. If only a report exists, read its thread first. Stop and tell
+   the user if someone there is already working on a fix, and otherwise carry
+   on with the steps below. Link to any earlier report or fix in the final
+   response, so that the user does not miss it. If the archives could not be
+   searched, say so explicitly.
 #. Write a fix for the bug. This part is not optional: except in a few very
    rare cases, an AI assistant able to find a bug is able to fix it. Note that
    fixes written in the same session as used to find the bug will generally
-- 
2.56.1

