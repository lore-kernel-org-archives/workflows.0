Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797593;
	b=g2IpCKcInn/BaQfJhonlw0+HpWqy+KnlISVAerrtm/1LsJXvccampcb/xr51lv/xp2W7
	 CVN+moSrQ+2fpVAEuA6OT3nUXIJAm+zBXiWzunHMKUa3WkvfeXR6e6t8+k9WahlHwmnjk
	 Mdea/I5veQWqcgK/AhKu4G6eVwBikt7g0qFzylC9nF0jXyT1QtcNJABw1kp5MiHkioVGS
	 1bhW7l1qsLox5IEe2VTuctfjyEPsDji5vYPhpL0GiRa8exOvOe+8MYoMDx7xDRXRSWFMh
	 gX1oBr0FBILGa0x1OnOrBnaITNf86/53lG+6FCvhqeM12Sfa1yBunYB0Nv9xJHk9zWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=xzABmjczCwqMCCEdpfEXDPEc/PLC/ofP7pH6b5yu+Ms=;
	b=1hcsGwwNSNSiQf+gxOsnHGrtu1/mjd7i69B9/O8pmpUET7tOWwVvNcX8x81fxtGs/eu7
	 54ricmzkEr9NCBqa2fxv+U1CEup4Hhp5VGBcstrOnIiOGDJecq7Ea8MwXwI7j5XBorWCA
	 Ph7Ib9H0oRQe0bDPhGnKFZb/vc9iWIKJbfLRGpDD2P5kwFfNfyV0xgEzKKmFWR4N8CU0V
	 TKYwpw+RDlg71s33WfTMszMNJH3bOBw5GbEQOm/EeSNg/JDXbqMfIwk0l16UHgMeqOgs/
	 0m3GbBmSkqm7uDN+PVZnE2LUcQbLS1BfR09s8YkdSs84nvSdFKQrT+8dDgJXlLX0Sbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wG3Nximg;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D300606A33A
	for <workflows@vger.kernel.org>; Wed,  9 Dec 2026 06:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D300606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=wG3Nximg
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b6fc6923f7so8263317b3.3
        for <workflows@vger.kernel.org>; Tue, 08 Dec 2026 22:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796797592; x=1797402392; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xzABmjczCwqMCCEdpfEXDPEc/PLC/ofP7pH6b5yu+Ms=;
        b=wG3Nximgo3BKj9B3kdZTX5WeyXnHpTtF6LMvObaZ+i4yw+AEn9LYcKByk3lqhWdA8j
         zaAcrGG3OZs0W7zbOWNFHIVAm/CK3bWXcdIO2SKkItrNyOqdRVdhghjOGjBDoVKontzt
         RlaD1tIysNUPLr5BKu4sJn35Mn5o6CK6aMAIg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797592; x=1797402392;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xzABmjczCwqMCCEdpfEXDPEc/PLC/ofP7pH6b5yu+Ms=;
        b=N8hEm5C7iS+Z+HIncARi6uTBlW4KwroJRd7CNdAnWkp3WxKhqpdQd+lMqHH1Ps/Jmi
         t0X/ii19oA9aSO4WMVxm1YcdsguyeyJYEeEllq/aR61z4crIar2H+8fks79phMMTcxzF
         ZVwahGBmvA1sYz1yEe1G1mUfU4B2FOcJqpv4rRnV6ljyT0rBHgIn/PHtwtstrIasoqWQ
         axxxi0X79R6eKvkZTMjvA+qlwHvtmpQoexHT3wxOVmPM4S8EMOGbVxHbmGwHYofPC1QQ
         ZakuhxdfWD1vmX7DhEZ6ldN2WsQ+pnwFfnaEUQP545vN2u5Rs8uOWy5ItZKKllKT03Jt
         +P1w==
X-Forwarded-Encrypted: i=1; AL+hErF1paYlFqcP+TQb6dUGvURimSroXbCsuKdmVSIL3nAysX7l5Ux5tl2cgHYuNitSXDYuXCs2OM0+Ubg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8TUnSRTxIgC3rQsVHhgh8252EjoWOSPuYUZw8KOaM/PKa/NNKY
	z25d+CrvYxZ1JptiFESQPPUZuucr67sSnfOBIjQewkqS3kjrFi8l+JJUHdw3K142Hdc=
X-Gm-Gg: AZFdTZeWh8+J2iBKOY/8aoYd+BXX0+HLRSXpnecg/JLaFqArg+ySkGwPIq0ZyfYbMnm
	I0s8l4HBPGER0NK84X9gswfy1BU3/cJUSdInEA3qznzlgUIi5yjWMDKIqOsb+Bu+5Uih7mtMLwY
	xxXARMA6u/tIZhoJQ7e5XGc3fzVwSPPvH+4XsWE8nfWBsts4y/s5g5Lsoia+XtAScceLhvXnunL
	xvI+b7hl1HwGFHxusgv5lq9FMGbVQPw2vGGwHMRfPsfqItcvdNQ8wFRNucaA1cWtJR8czyt4lSx
	YV8sj2Iu8hAgrh9pj1lmcHglNjJOo43vl4Rnyx0uHP15E6Gz9GLpDP/h+SzL8ADbMlmJlT3ExG7
	oRcpwAN1NPksoLelrqLkM6y87aZqOrwad6xHg2Hqt6eMCWDSldt+EkvNgn1qb+ZLgo1eMmVl2QI
	WY6isQg4f/8i5I2Bjk6j+lvFIDIZ5VIfOyTynalNJQkzj644+57EnOWSkuH/G/uFzVeTGgigjas
	+LMsUVqE9lT2I+e3ISPfUYr4LCsmmN5ijBWjdnHNxX//tHDWYdsPjzp9WmjysOgRJFYwqYnRVMs
	Lnn5dpQoL9oC7WBErH5ITwgpkSQKAguNetOgnYVwYeEZJ+Htg9HXO3w9twP9w967FZObSx8uOIF
	41hNWU+dWvKsPRQ84NStM4QUAsOtBA/KnnetxSpAQORQ5iO7e7/hpyvVE67ELQgGaCo8m1ahJkm
	nKX2Jvs2sFqS+e0Qb7d72yMiwILC2tioHHbNTbXiSgwRTTlzocEmfRy5UICTKiAV1cJoKE0ElNm
	bVIAalV3L8eJ9Dlh8Y=
X-Received: by 2002:a05:690c:4444:b0:8b5:94b8:a17 with SMTP id 00721157ae682-8b735af338emr7200977b3.37.1796797592111;
        Tue, 08 Dec 2026 22:26:32 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73670192asm5986427b3.42.2026.12.08.22.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:26:31 -0800 (PST)
Date: Wed, 09 Dec 2026 01:26:28 -0500
Message-ID: <cbfafb59e6bbc9a272cf03df5d227502f929ea0a.1796791543.git.chris@chrisdown.name>
In-Reply-To: <cover.1796791543.git.chris@chrisdown.name>
References: <cover.1796791543.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] docs: coding-assistants: Tell assistants to search the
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
---
 Documentation/process/coding-assistants.rst | 30 +++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/Documentation/process/coding-assistants.rst b/Documentation/process/coding-assistants.rst
index 562ebf3114da..53d669f6581a 100644
--- a/Documentation/process/coding-assistants.rst
+++ b/Documentation/process/coding-assistants.rst
@@ -54,6 +54,36 @@ these steps:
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
+   If an earlier report or fix exists, stop here and tell the user about it.
+   If the archives could not be searched, say so explicitly.
 #. Write a fix for the bug. This part is not optional: except in a few very
    rare cases, an AI assistant able to find a bug is able to fix it. Note that
    fixes written in the same session as used to find the bug will generally
-- 
2.56.1

