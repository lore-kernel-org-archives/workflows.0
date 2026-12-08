Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740638;
	b=Uui+HetnCQ1G/fWZSE1NwSz/9V5U6MoHQrRaPYneDC+Wp3tO2Gu7kWkWcygrEeO7shm5
	 FGs8ULYjqVFHSAyRzeeO292u4EFHrSLUjQh+p75+lPSLW8ofi7D+R5ksbgVKEQ5+TxgFm
	 kqfbuJDViXx3n28RSXZCaKJErWczcshMasBqpy3ng/SiYGHMNu1m4IdDPwjzuxOD7CyjS
	 iGDbKY7UfJcjBBRh5NZGq9uFMs11VLeGqDMiQs81WelwsYL1M4DGPX9gHlc09WA4fuL2P
	 /2Qs70mFgjfJ3LsgXlTVo0uIP9MILhM2ReORCkDKlAJbaKfIIwZbxNcsSZ9S8ckdnSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740638;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Cq3jLZ5dbVQ2JgYp0iGAnilgx2cUCe2DyjSa8+fduVQ=;
	b=MCoq6yqsmtKtuJcFpxHN32mrLRGfhVZ487IoZZQ6cL1/eskeGFiEwrHIbm/YnWcwNG0j
	 NedX+PZQvMViIak2tE8hZm45JwBD6hHSCrT4vAiTOVouqexTxDeESdsoWTXtpDdSrODx1
	 UVmb14BKUrXiNmT4NaNA3db8gZb31e2ohIfsZKJIRTjvVlnorp4VgVugZFJN8fXGya354
	 /NqzGFr1AAKtLh+kW38A96bCNXP4U67j/GuUdkPGh0A1CkQiQY2ZNMjYP4UCWCb/3y1T/
	 UR9ne7ID7Z+jKQNwp17ylCIWcmEDsdww5dj18/hbusoLdN4C7KMKFIeY4HPbEkM6TGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z9XVYyFY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43124606A333;
	Tue,  8 Dec 2026 14:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z9XVYyFY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D3B01F0092B;
	Tue,  8 Dec 2026 14:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796740637;
	bh=Cq3jLZ5dbVQ2JgYp0iGAnilgx2cUCe2DyjSa8+fduVQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Z9XVYyFY+zl7KAUH/MJ7JTiTK9R6W0HQTTx9hszgUtmFyw14fTERqJt8uIVm+2Vga
	 TKUxDCr+r1IJjra3s3CGbED+QCmejqo3/3rn9FsGyf/zXPgrDaF1NTIc+ENChuJ/yz
	 MmcdjhUTQMgB5KF/FHlawKIS6HSo2P88uM9D2OSU=
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] docs: coding-assistants: Tell assistants to search
 the lists for an earlier fix
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>, workflows@vger.kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, w@1wt.eu, sashal@kernel.org, 
 arighi@nvidia.com, rostedt@goodmis.org, tj@kernel.org, 
 konstantin@linuxfoundation.org, ljs@kernel.org, 
 laurent.pinchart@ideasonboard.com, kernel-team@meta.com
In-Reply-To: <f538b63fff4c976a2d33d35d9986743e21568d6e.1796704776.git.chris@chrisdown.name>
References: <cover.1796704776.git.chris@chrisdown.name>
 <f538b63fff4c976a2d33d35d9986743e21568d6e.1796704776.git.chris@chrisdown.name>
Date: Tue, 08 Dec 2026 14:37:09 +0000
Message-Id: <179674062993.79773.12632156565287114476.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3696;
 i=konstantin@linuxfoundation.org; h=from:subject:message-id;
 bh=Tb1AhASkpiVzf8+HYtzma7IZalLTHp0Dfri1t2kNT2E=;
 b=owGbwMvMwCW27YjM47CUmTmMp9WSGLIlxCQKknzXPzukFHTiCa/9zs2X924888F6/zv29SZHV
 zR/W/hMtqOUhUGMi0FWTJGlbF/spqDChx5y6T2mMHNYmUCGMHBxCsBELoQx/C9M17r1/Q0fkzvv
 V8WKjHe3vwQvMTxz35Wv5E4ZV9MqgX8M//S+3eaoPLh65zGBrcXHr1vJCF6xm/jFvK239VJRh01
 BJQMA
X-Developer-Key: i=konstantin@linuxfoundation.org; a=openpgp;
 fpr=DE0E66E32F1FDD0902666B96E63EDCA9329DD07E

> This would have helped recently with a sched_ext fix [0]. In that case,
> the LLM checked that v7.4-rc5 still had the bug, wrote a reproducer and
> fix, and the patch was applied shortly minutes after it was posted.
> Unfortunately it then was backed out shortly afterwards because a fix
> for the same bug had been on the list since May and was acked in June
> [1].
> 
> Obviously this isn't really deterministic, but in my tests with a few
> existing pending patches that aren't in the tree, this does seem to
> cause Claude Code to notice that it is doing work that's already on the
> list.
> 
> Link: https://lore.kernel.org/r/20261204093507.424049cf@gandalf.local.home [0]
> Link: https://lore.kernel.org/r/20260624091648.271891-1-quzicheng@huawei.com [1]
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/process/coding-assistants.rst | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/Documentation/process/coding-assistants.rst b/Documentation/process/coding-assistants.rst
> index 562ebf3114da..95ee1d7a1a30 100644
> --- a/Documentation/process/coding-assistants.rst
> +++ b/Documentation/process/coding-assistants.rst
> @@ -54,6 +54,15 @@ these steps:
>     attempting to create a reproducer to demonstrate it. Lacking it may cause
>     the report to be ignored, as many unverified bug reports sent to maintainers
>     happen to be invalid. Stop here if it finally looks wrong.
> +#. Before writing a fix, search the mailing list archives for an earlier
> +   report or fix of the same bug. This is important, because patches that were
> +   posted but not merged do not show in the git tree. You can use
> +   ``lei q -I https://lore.kernel.org/all/`` to search for them, and use
> +   ``b4 mbox`` to fetch a thread. Search for the names of the functions

I think `lei` is unlikely to be installed locally, so I would replace
`lei q` with a curl call:

    #. Before writing a fix, search the mailing list archives for an earlier
       report or fix of the same bug. This is important, because patches that were
       posted but not merged do not show in the git tree. You can use:

       curl -sG -A 'coding-assistant/1.0' https://lore.kernel.org/all/ \
            --data-urlencode 'q=QUERY'

       which returns a short list of matching messages. Keep the ``-A`` option:
       lore.kernel.org may refuse search requests that use curl's default
       User-Agent. Combine these search terms:

       - ``dfn:path/to/file.c``: patches that touch a file
       - ``dfhh:function_name``: patches that change a function
       - ``abcdef123456*``: the start of the ID of the commit that introduced
         the bug, as used in Fixes: tags (keep the ``*``, because tags may use
         more than 12 characters)
       - ``d:YYYYMMDD..``: skip messages older than this date

We should also instruct the agent to use --minimize with the b4 call,
because that will help significantly reduce the amount of the model
context the mbox will consume:

       To read a thread from the results, use ``b4 mbox --minimize -o- MESSAGE-ID``.
       If b4 is not available, fetch the whole thread as an mbox directly::

       curl -s -A 'coding-assistant/1.0' \
            https://lore.kernel.org/all/MESSAGE-ID/t.mbox.gz | zcat

       or a single message from ``https://lore.kernel.org/all/MESSAGE-ID/raw``.
       MESSAGE-ID is written without the angle brackets.

       If an earlier report or fix exists, stop here and tell the user about
       it. If the archives could not be searched, say so explicitly.

-K

-- 
Konstantin Ryabitsev <konstantin@linuxfoundation.org>
